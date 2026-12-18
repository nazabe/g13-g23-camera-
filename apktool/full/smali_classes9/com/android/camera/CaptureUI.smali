.class public Lcom/android/camera/CaptureUI;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Lcom/android/camera/FocusOverlayManager$FocusUI;
.implements Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/android/camera/PreviewGestures$SingleTapListener;
.implements Lcom/android/camera/SettingsManager$Listener;
.implements Lcom/android/camera/ui/PieRenderer$FucosExposureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/CaptureUI$DecodeImageForReview;,
        Lcom/android/camera/CaptureUI$MainHandler;,
        Lcom/android/camera/CaptureUI$ZoomChangeListener;,
        Lcom/android/camera/CaptureUI$DecodeTask;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION:I = 0x12c

.field private static final ANIM_DURATION:I = 0xe6

.field private static final AUTOMATIC_MODE:I = 0x0

.field private static final CLICK_THRESHOLD:I = 0xc8

.field private static final DRAW_IDS:[I

.field private static EXPOS_VALUE:I = 0x0

.field public static final FAST_RUN_VIDEO:Ljava/lang/String; = "android.camera.action.SHORTCUT_VIDEO"

.field private static final FILTER_MENU_IN_ANIMATION:I = 0x1

.field private static final FILTER_MENU_NONE:I = 0x0

.field private static final FILTER_MENU_ON:I = 0x2

.field private static final FOCUS_CENTER_X:I = 0x4c

.field private static final FOCUS_CENTER_Y:I = 0x4c

.field private static final HIDE_CENTER_FOCUS:I = 0x3

.field private static final HIDE_LONGSHOT_TOAST:I = 0x5

.field private static final HIGHLIGHT_COLOR:I = -0xcc4a1b

.field private static final LIMITE_DISTANCE_DELTA_Y:I = 0x2

.field private static final LONG_PRESS_RESPONSE_TIME:I = 0x1f4

.field private static MAX_EXPOS_VALUE:I = 0x0

.field private static MIN_EXPOS_VALUE:I = 0x0

.field private static final MSG_HIDE_SCALEVIEW:I = 0xc8

.field public static final PICAUTO_BOKEH_MODE:I = 0x1

.field public static final PICAUTO_NIGHT_MODE:I = 0x2

.field private static final SHOW_LONGSHOT_TOAST:I = 0x4

.field private static final STOP_DRAG_TO_FOCUS:I = 0x2

.field private static final STOP_SHUTTER_BUTTON_PROGRESS:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_CaptureUI"

.field private static final mDefaultExpoValue:I = 0x32

.field public static mDrawableBtnAI_OFF:I

.field public static mDrawableBtnAI_ON:I

.field public static mDrawableBtnFLASH_AUTO:I

.field public static mDrawableBtnFLASH_Normal:I

.field public static mDrawableBtnFLASH_OFF:I

.field public static mDrawableBtnFLASH_ON:I

.field public static mDrawableBtnFilterFocus:I

.field public static mDrawableBtnHDR_AUTO:I

.field public static mDrawableBtnHDR_Normal:I

.field public static mDrawableBtnHDR_OFF:I

.field public static mDrawableBtnHDR_ON:I

.field public static mDrawableBtnModeSpecialCamera:I

.field public static mDrawableBtnMoreSetting:I

.field public static mDrawableBtnNewShutter:I

.field public static mDrawableBtnSwitchPhotoFacing:I

.field public static mDrawableBtnThumbnail:I


# instance fields
.field private final PICAUTO_TEXT:[I

.field private Recordtimer:Ljava/util/Timer;

.field private Recordtimertask:Ljava/util/TimerTask;

.field private cameraControlsLayout:Landroid/widget/FrameLayout;

.field private circleView:Lcom/android/camera/ui/CircleRotateView;

.field private firstDown:Z

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public firstPreviewFrame:I

.field public hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

.field private intercepted:Z

.field private isFocusInDraging:Z

.field private isFocusViewVisible:Z

.field private isLongPressDone:Z

.field private isNeedClearFocusView:Z

.field private isNeedUpdateThumbnail:Z

.field public isPreviewDataBack:Z

.field private isScaleVisable:Z

.field private isTouchToFocusView:Z

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mAnimationManager:Lcom/android/camera/AnimationManager;

.field private mAspectRatio:F

.field private mBottomBloker:Landroid/view/View;

.field private mBottomMargin:I

.field private mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

.field private mCameraUI:Lcom/android/camera/CameraUI;

.field private mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

.field private mControlPanelToggleButton:Landroid/widget/ToggleButton;

.field private mCountDownView:Lcom/android/camera/ui/CountDownView;

.field public mCurrentHyxZoomLevel:I

.field private mCurrentPicautoMode:I

.field private mCurrentTouchTime:J

.field private mCurrentTouchX:I

.field private mCurrentTouchY:I

.field private mDataCallback:Lcom/android/camera/CaptureModule$PreviewFrameListener;

.field private mDecodeTaskForReview:Lcom/android/camera/CaptureUI$DecodeImageForReview;

.field private mDisplaySize:Landroid/graphics/Point;

.field private mDownSampleFactor:I

.field private mDragCount:I

.field private mExposListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mFaceView:Lcom/android/camera/ui/FaceView;

.field private mFilterLayout:Landroid/view/ViewGroup;

.field private mFilterMenuStatus:I

.field private mFirstDetectNight:I

.field private mFirstDetectPortrait:I

.field private mFirstDownX:F

.field private mFirstDownY:F

.field private mFlashOverlay:Landroid/view/View;

.field public mFocusBox:Landroid/widget/ImageView;

.field private mFocusCenterX:I

.field private mFocusCenterY:I

.field private mFocusLayout:Landroid/widget/RelativeLayout;

.field public mFocusLock:Landroid/widget/ImageView;

.field private mFocusRotateLayout:Landroid/widget/RelativeLayout;

.field private mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

.field private mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

.field private mFucosLayout:Landroid/widget/RelativeLayout;

.field public mFucosView:Landroid/widget/SeekBar;

.field private mFucosViewLeft:I

.field private mFullScreeRat:F

.field private mGLSurfaceView:Lcom/android/camera/deepportrait/GLCameraPreview;

.field public mGestures:Lcom/android/camera/PreviewGestures;

.field private mGpsDialog:Landroid/app/AlertDialog;

.field private mHandler:Landroid/os/Handler;

.field private mHyxZoomInflater:Landroid/view/LayoutInflater;

.field public mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

.field private mHyxZoomSelecterItemResource:[I

.field private mHyxZoomSelecterList:Landroid/widget/LinearLayout;

.field private mInforDetailIcon:Landroid/widget/ImageView;

.field private mIsAutoFrontSoftLight:Z

.field private mIsTouchAF:Z

.field private mLastFocusX:I

.field private mLastFocusY:I

.field private mLastMode:I

.field private mLastMoveX:I

.field private mLastMoveY:I

.field private mLastTouchTime:J

.field private mLongPressRunnable:Ljava/lang/Runnable;

.field public mMacroView:Lcom/android/camera/ui/RotateImageView;

.field private mMatrix:Landroid/graphics/Matrix;

.field private mMaxFocusX:I

.field private mMaxFocusY:I

.field private mMinFocusX:I

.field private mMinFocusY:I

.field private mModeFirstRunDialog:Landroid/app/AlertDialog;

.field private mModule:Lcom/android/camera/CaptureModule;

.field public mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

.field public mMoreTabFloatingButtonsGroup:Landroid/widget/RelativeLayout;

.field private mMoreTabInfoIcon:Landroid/widget/ImageView;

.field private mMoreTabSettingsIcon:Landroid/widget/ImageView;

.field private mMoveCount:I

.field private mMuteButton:Lcom/android/camera/ui/RotateImageView;

.field private final mOnLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mOrienTationLastValue:I

.field private mOrienTationValue:I

.field private mOrientation:I

.field public mPieRenderer:Lcom/android/camera/ui/PieRenderer;

.field private mPreviewCover:Landroid/widget/ImageView;

.field private mPreviewCover2:Landroid/widget/ImageView;

.field private mPreviewHeight:I

.field private mPreviewLayout:Landroid/widget/FrameLayout;

.field private mPreviewLineHeight:I

.field private mPreviewLineWidth:I

.field private mPreviewRect:Landroid/graphics/RectF;

.field private mPreviewWidth:I

.field public mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

.field public mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

.field private mRecordingTimeRect:Landroid/view/View;

.field private mRecordingTimeView:Landroid/widget/TextView;

.field private mRelightCover:Landroid/widget/ImageView;

.field public mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

.field private mReviewDoneButton:Landroid/widget/ImageView;

.field private mReviewImage:Landroid/widget/ImageView;

.field private mReviewImageBacground:Landroid/widget/ImageView;

.field private mReviewPlayButton:Landroid/widget/ImageView;

.field private mReviewRetakeButton:Landroid/widget/ImageView;

.field private mRootView:Landroid/view/View;

.field private mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

.field public mRulerBackground:Landroid/view/View;

.field public mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

.field public mRulerView:Lcom/android/camera/ui/RulerView;

.field private mScaledTextureHeight:F

.field private mScaledTextureWidth:F

.field private mScreenBrightness:F

.field private mScreenHeight:I

.field private mScreenRatio:I

.field private mScreenWidth:I

.field private mSeekBarBottom:I

.field private mSeekBarLeft:I

.field private mSeekBarRight:I

.field private mSeekBarTop:I

.field private mSelfieView:Lcom/android/camera/ui/SelfieFlashView;

.field private mSettingsManager:Lcom/android/camera/SettingsManager;

.field private mShutterButton:Lcom/android/camera/ShutterButton;

.field private mShutterProgress:Landroid/widget/ImageView;

.field private mStartX:F

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mSwitchPicFlag:Z

.field private mSwitchPlayFlag:Z

.field private mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

.field public mTabDeleteFrameLayout:Landroid/widget/FrameLayout;

.field public mTabDeleteTextView:Landroid/widget/TextView;

.field private mTextureView:Lcom/android/camera/ui/RoundTextureView;

.field private mThumbailMatrix:Landroid/graphics/Matrix;

.field private mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

.field private mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

.field private mTimeLapseLabel:Landroid/widget/TextView;

.field private mTimeRecordColor:I

.field private mTimelapseX:Landroid/widget/TextView;

.field private mTimelapselTime:Landroid/widget/TextView;

.field private mTimerFlag:I

.field private mToastText:Lcom/android/camera/ui/ToastText;

.field private mTopBloker:Landroid/view/View;

.field private mTopMargin:I

.field private final mTouchListener:Landroid/view/View$OnTouchListener;

.field private mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

.field private mTryViewLastImage:Z

.field private mUIhidden:Z

.field private mUriUpdateDone:Z

.field private mVideoBtnPause:Landroid/widget/ImageButton;

.field private mVideoBtnPlay:Landroid/widget/ImageButton;

.field private mViewLongPressCount:I

.field public mWideZoomView:Lcom/android/camera/ui/RotateTextView;

.field public mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

.field private mZoomStart:Z

.field public mZoomView:Landroid/view/View;

.field public mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

.field private orientation_flag:Z

.field public quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

.field private recordingLayout:Landroid/widget/LinearLayout;

.field public rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

.field private scaleX:F

.field private scaleY:F

.field private switch_flag_180:Z

.field private translateXInFloatWindow:F

.field private tvRecording:Landroid/widget/TextView;

.field private tv_longshot:Lcom/android/camera/ui/RotateTextView;

.field private useTextureSize:Z

.field private zoomMax:Ljava/lang/Float;


# direct methods
.method public static synthetic $r8$lambda$TT-BMxv7RC5r2sgXd4ypaznbL3M(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->lambda$switchPic$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$iuNHrzJIBIRs3iAH1TwSVXv9n5Q(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->lambda$clearThumbnailBitmap$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$jBQKfnyo8hxuN7STGp_f_YL0HBo(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->lambda$stopVideoBtnAnim$2()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x12

    new-array v0, v0, [I

    .line 330
    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/camera/CaptureUI;->DRAW_IDS:[I

    const/16 v0, 0x32

    .line 376
    sput v0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    const v0, 0x7f0803e0

    .line 434
    sput v0, Lcom/android/camera/CaptureUI;->mDrawableBtnThumbnail:I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f080455
        0x7f0804e9
        0x7f0804bb
        0x7f080550
        0x7f080075
        0x7f080545
        0x7f080167
        0x7f08055e
        0x7f080174
        0x7f080450
        0x7f080543
        0x7f08044f
        0x7f0800d4
        0x7f0800f4
        0x7f08054a
        0x7f080176
        0x7f08005f
        0x7f0800ca
    .end array-data
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CaptureModule;Landroid/view/View;)V
    .locals 8

    .line 495
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 211
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mGLSurfaceView:Lcom/android/camera/deepportrait/GLCameraPreview;

    const/4 v1, 0x0

    .line 214
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentPicautoMode:I

    .line 216
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    .line 220
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    iput-object v2, p0, Lcom/android/camera/CaptureUI;->mDisplaySize:Landroid/graphics/Point;

    const/4 v2, 0x0

    .line 222
    iput v2, p0, Lcom/android/camera/CaptureUI;->mScreenBrightness:F

    const/4 v3, 0x1

    .line 228
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->mSwitchPicFlag:Z

    .line 229
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mSwitchPlayFlag:Z

    .line 238
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    .line 242
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    .line 261
    iput v1, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    .line 262
    iput v1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    .line 263
    iput v1, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    const/high16 v4, 0x3f800000    # 1.0f

    .line 264
    iput v4, p0, Lcom/android/camera/CaptureUI;->scaleX:F

    .line 265
    iput v4, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    .line 273
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->intercepted:Z

    .line 274
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->firstDown:Z

    .line 275
    iput v3, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    const/4 v4, -0x1

    .line 278
    iput v4, p0, Lcom/android/camera/CaptureUI;->mLastMode:I

    .line 289
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->switch_flag_180:Z

    .line 290
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->orientation_flag:Z

    .line 298
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    const/4 v5, 0x4

    .line 303
    iput v5, p0, Lcom/android/camera/CaptureUI;->mDownSampleFactor:I

    .line 307
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mDecodeTaskForReview:Lcom/android/camera/CaptureUI$DecodeImageForReview;

    .line 323
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    .line 324
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    .line 325
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mPreviewRect:Landroid/graphics/RectF;

    const v6, 0x3faaaaab

    .line 326
    iput v6, p0, Lcom/android/camera/CaptureUI;->mAspectRatio:F

    .line 327
    iput v1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    .line 328
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->useTextureSize:Z

    const/16 v6, 0x12

    new-array v6, v6, [I

    .line 350
    fill-array-data v6, :array_0

    iput-object v6, p0, Lcom/android/camera/CaptureUI;->PICAUTO_TEXT:[I

    .line 382
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    .line 383
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    .line 384
    iput v1, p0, Lcom/android/camera/CaptureUI;->mSeekBarLeft:I

    .line 385
    iput v1, p0, Lcom/android/camera/CaptureUI;->mSeekBarTop:I

    .line 386
    iput v1, p0, Lcom/android/camera/CaptureUI;->mSeekBarRight:I

    .line 387
    iput v1, p0, Lcom/android/camera/CaptureUI;->mSeekBarBottom:I

    .line 389
    iput v1, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    .line 390
    iput v1, p0, Lcom/android/camera/CaptureUI;->mScreenHeight:I

    .line 391
    iput v1, p0, Lcom/android/camera/CaptureUI;->mFucosViewLeft:I

    .line 392
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchX:I

    .line 393
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchY:I

    .line 394
    iput v1, p0, Lcom/android/camera/CaptureUI;->mLastFocusX:I

    .line 395
    iput v1, p0, Lcom/android/camera/CaptureUI;->mLastFocusY:I

    .line 396
    iput v1, p0, Lcom/android/camera/CaptureUI;->mMinFocusX:I

    .line 397
    iput v1, p0, Lcom/android/camera/CaptureUI;->mMinFocusY:I

    .line 398
    iput v1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusX:I

    .line 399
    iput v1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusY:I

    const/16 v6, 0x168

    .line 400
    iput v6, p0, Lcom/android/camera/CaptureUI;->mFocusCenterX:I

    .line 401
    iput v1, p0, Lcom/android/camera/CaptureUI;->mFocusCenterY:I

    .line 402
    iput v1, p0, Lcom/android/camera/CaptureUI;->mFirstDetectPortrait:I

    .line 403
    iput v1, p0, Lcom/android/camera/CaptureUI;->mFirstDetectNight:I

    .line 404
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mZoomStart:Z

    .line 405
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->mUriUpdateDone:Z

    .line 406
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mTryViewLastImage:Z

    .line 409
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isScaleVisable:Z

    .line 412
    iput v1, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    .line 414
    iput v1, p0, Lcom/android/camera/CaptureUI;->mTimerFlag:I

    const v6, 0x400aaaab

    .line 415
    iput v6, p0, Lcom/android/camera/CaptureUI;->mFullScreeRat:F

    .line 416
    iput v4, p0, Lcom/android/camera/CaptureUI;->mOrienTationValue:I

    .line 417
    iput v4, p0, Lcom/android/camera/CaptureUI;->mOrienTationLastValue:I

    const-wide/16 v6, 0x0

    .line 435
    iput-wide v6, p0, Lcom/android/camera/CaptureUI;->mLastTouchTime:J

    .line 436
    iput-wide v6, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchTime:J

    .line 440
    new-instance v4, Lcom/android/camera/CaptureUI$1;

    invoke-direct {v4, p0}, Lcom/android/camera/CaptureUI$1;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v4, p0, Lcom/android/camera/CaptureUI;->mExposListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 1293
    iput-boolean v3, p0, Lcom/android/camera/CaptureUI;->isNeedUpdateThumbnail:Z

    .line 1686
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isPreviewDataBack:Z

    .line 1785
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    .line 1798
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mDataCallback:Lcom/android/camera/CaptureModule$PreviewFrameListener;

    .line 2139
    new-instance v0, Lcom/android/camera/CaptureUI$MainHandler;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$MainHandler;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    .line 3847
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isNeedClearFocusView:Z

    .line 4796
    new-instance v0, Lcom/android/camera/CaptureUI$66;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$66;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mOnLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 4804
    iput v1, p0, Lcom/android/camera/CaptureUI;->mMoveCount:I

    .line 4805
    iput v1, p0, Lcom/android/camera/CaptureUI;->mDragCount:I

    .line 4806
    iput v1, p0, Lcom/android/camera/CaptureUI;->mViewLongPressCount:I

    const/16 v0, 0x30

    .line 4807
    iput v0, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    .line 4808
    iput v0, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    .line 4809
    iput v2, p0, Lcom/android/camera/CaptureUI;->mFirstDownX:F

    .line 4810
    iput v2, p0, Lcom/android/camera/CaptureUI;->mFirstDownY:F

    .line 4811
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isTouchToFocusView:Z

    .line 4812
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isLongPressDone:Z

    .line 4816
    new-instance v0, Lcom/android/camera/CaptureUI$67;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$67;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mLongPressRunnable:Ljava/lang/Runnable;

    .line 4829
    new-instance v0, Lcom/android/camera/CaptureUI$68;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$68;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTouchListener:Landroid/view/View$OnTouchListener;

    .line 496
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 497
    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 498
    iput-object p3, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    .line 499
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initDrawableResources()V

    .line 501
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    if-nez p1, :cond_0

    .line 503
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 504
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    .line 505
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->init()V

    .line 507
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 509
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const p2, 0x7f09036e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/RoundTextureView;

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    .line 510
    invoke-virtual {p1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 512
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mDisplaySize:Landroid/graphics/Point;

    invoke-virtual {p1, p2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 513
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mDisplaySize:Landroid/graphics/Point;

    iget p2, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-static {p2, p1}, Lcom/android/camera/util/CameraUtil;->determineRatio(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    if-ne p1, v3, :cond_2

    .line 515
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mDisplaySize:Landroid/graphics/Point;

    iget p2, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    if-le p2, p1, :cond_1

    goto :goto_0

    :cond_1
    move p2, p1

    .line 516
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f0703e4

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 517
    iget-object p3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f0703e1

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 518
    div-int/2addr p2, v5

    mul-int v0, p2, p1

    add-int/2addr p1, p3

    div-int/2addr v0, p1

    iput v0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    sub-int/2addr p2, v0

    .line 519
    iput p2, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    .line 521
    :cond_2
    new-instance p1, Lcom/android/camera/CameraUI;

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {p1, p2}, Lcom/android/camera/CameraUI;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    .line 522
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070169

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/camera/CaptureUI;->mMinFocusX:I

    .line 523
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/camera/CaptureUI;->mMinFocusY:I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f120306
        0x7f1202c5
        0x7f1202cb
        0x7f12030c
        0x7f1202fb
        0x7f12030a
        0x7f1202ff
        0x7f12030d
        0x7f120302
        0x7f120305
        0x7f120309
        0x7f120304
        0x7f1202fd
        0x7f1202fe
        0x7f12030b
        0x7f120301
        0x7f120300
        0x7f1202fc
    .end array-data
.end method

.method static synthetic access$000(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->firstDown:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->firstDown:Z

    return p1
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 179
    sput p0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    return p0
.end method

.method static synthetic access$1100(Lcom/android/camera/CaptureUI;)J
    .locals 2

    .line 179
    iget-wide v0, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchTime:J

    return-wide v0
.end method

.method static synthetic access$1102(Lcom/android/camera/CaptureUI;J)J
    .locals 0

    .line 179
    iput-wide p1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchTime:J

    return-wide p1
.end method

.method static synthetic access$1200(Lcom/android/camera/CaptureUI;)J
    .locals 2

    .line 179
    iget-wide v0, p0, Lcom/android/camera/CaptureUI;->mLastTouchTime:J

    return-wide v0
.end method

.method static synthetic access$1202(Lcom/android/camera/CaptureUI;J)J
    .locals 0

    .line 179
    iput-wide p1, p0, Lcom/android/camera/CaptureUI;->mLastTouchTime:J

    return-wide p1
.end method

.method static synthetic access$1300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/android/camera/CaptureUI;)Landroid/widget/ToggleButton;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mControlPanelToggleButton:Landroid/widget/ToggleButton;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mInforDetailIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/ThumbnailImageView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/android/camera/CaptureUI;)Landroid/widget/FrameLayout;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mLastFocusX:I

    return p0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 179
    sget v0, Lcom/android/camera/CaptureUI;->MAX_EXPOS_VALUE:I

    return v0
.end method

.method static synthetic access$2000(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mLastFocusY:I

    return p0
.end method

.method static synthetic access$2100(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 179
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->hideFocsuViewInCenter()V

    return-void
.end method

.method static synthetic access$2200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tv_longshot:Lcom/android/camera/ui/RotateTextView;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/TimeLapsButtonView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/camera/CaptureUI;)Landroid/view/View;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/android/camera/CaptureUI;)Lcom/android/camera/SettingsManager;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraUI;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FocusIndicator;
    .locals 0

    .line 179
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getFocusIndicator()Lcom/android/camera/ui/FocusIndicator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3100(Lcom/android/camera/CaptureUI;)Ljava/util/List;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3102(Lcom/android/camera/CaptureUI;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3200(Lcom/android/camera/CaptureUI;)Landroid/view/View;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mBottomBloker:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/android/camera/CaptureUI;)Landroid/view/View;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTopBloker:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->mUriUpdateDone:Z

    return p0
.end method

.method static synthetic access$3500(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isNeedClearFocusView:Z

    return p0
.end method

.method static synthetic access$3602(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    return p1
.end method

.method static synthetic access$3700(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mTimerFlag:I

    return p0
.end method

.method static synthetic access$3702(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mTimerFlag:I

    return p1
.end method

.method static synthetic access$3800(Lcom/android/camera/CaptureUI;)Landroid/widget/TextView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    return p0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 179
    sget v0, Lcom/android/camera/CaptureUI;->MIN_EXPOS_VALUE:I

    return v0
.end method

.method static synthetic access$4000(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    return p0
.end method

.method static synthetic access$4100(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    return p0
.end method

.method static synthetic access$4200(Lcom/android/camera/CaptureUI;F)V
    .locals 0

    .line 179
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureUI;->scaleTextureInFloatWindow(F)V

    return-void
.end method

.method static synthetic access$4300(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    return p0
.end method

.method static synthetic access$4400(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->scaleX:F

    return p0
.end method

.method static synthetic access$4500(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    return p0
.end method

.method static synthetic access$4600(Lcom/android/camera/CaptureUI;)Landroid/graphics/Matrix;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static synthetic access$4700(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    return p0
.end method

.method static synthetic access$4800(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    return p0
.end method

.method static synthetic access$4900(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->translateXInFloatWindow:F

    return p0
.end method

.method static synthetic access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    return p0
.end method

.method static synthetic access$5100(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FaceView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    return p0
.end method

.method static synthetic access$5302(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mFocusCenterY:I

    return p1
.end method

.method static synthetic access$5400(Lcom/android/camera/CaptureUI;)Ljava/lang/Float;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    return-object p0
.end method

.method static synthetic access$5502(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->mZoomStart:Z

    return p1
.end method

.method static synthetic access$5600(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mDownSampleFactor:I

    return p0
.end method

.method static synthetic access$5702(Lcom/android/camera/CaptureUI;Lcom/android/camera/CaptureUI$DecodeImageForReview;)Lcom/android/camera/CaptureUI$DecodeImageForReview;
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mDecodeTaskForReview:Lcom/android/camera/CaptureUI$DecodeImageForReview;

    return-object p1
.end method

.method static synthetic access$5800(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isLongPressDone:Z

    return p0
.end method

.method static synthetic access$5802(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isLongPressDone:Z

    return p1
.end method

.method static synthetic access$5900(Lcom/android/camera/CaptureUI;)Ljava/lang/Runnable;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mLongPressRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    return-object p0
.end method

.method static synthetic access$6000(Lcom/android/camera/CaptureUI;)Landroid/os/Handler;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$6100(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isTouchToFocusView:Z

    return p0
.end method

.method static synthetic access$6102(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isTouchToFocusView:Z

    return p1
.end method

.method static synthetic access$6200(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mFirstDownX:F

    return p0
.end method

.method static synthetic access$6202(Lcom/android/camera/CaptureUI;F)F
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mFirstDownX:F

    return p1
.end method

.method static synthetic access$6300(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mFirstDownY:F

    return p0
.end method

.method static synthetic access$6302(Lcom/android/camera/CaptureUI;F)F
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mFirstDownY:F

    return p1
.end method

.method static synthetic access$6402(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    return p1
.end method

.method static synthetic access$6502(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    return p1
.end method

.method static synthetic access$6600(Lcom/android/camera/CaptureUI;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 179
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureUI;->isMoveFocusViewEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$6700(Lcom/android/camera/CaptureUI;)I
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mDragCount:I

    return p0
.end method

.method static synthetic access$6702(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mDragCount:I

    return p1
.end method

.method static synthetic access$6708(Lcom/android/camera/CaptureUI;)I
    .locals 2

    .line 179
    iget v0, p0, Lcom/android/camera/CaptureUI;->mDragCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/camera/CaptureUI;->mDragCount:I

    return v0
.end method

.method static synthetic access$6802(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mMoveCount:I

    return p1
.end method

.method static synthetic access$6902(Lcom/android/camera/CaptureUI;I)I
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mViewLongPressCount:I

    return p1
.end method

.method static synthetic access$700(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RoundTextureView;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    return-object p0
.end method

.method static synthetic access$7000(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    return p0
.end method

.method static synthetic access$7100(Lcom/android/camera/CaptureUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$7200(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/RotateTextToast;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/CaptureUI;)F
    .locals 0

    .line 179
    iget p0, p0, Lcom/android/camera/CaptureUI;->mStartX:F

    return p0
.end method

.method static synthetic access$802(Lcom/android/camera/CaptureUI;F)F
    .locals 0

    .line 179
    iput p1, p0, Lcom/android/camera/CaptureUI;->mStartX:F

    return p1
.end method

.method static synthetic access$900(Lcom/android/camera/CaptureUI;)Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->intercepted:Z

    return p0
.end method

.method static synthetic access$902(Lcom/android/camera/CaptureUI;Z)Z
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->intercepted:Z

    return p1
.end method

.method private adjustFocusLayout(III)V
    .locals 4

    .line 5282
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_0

    return-void

    .line 5283
    :cond_0
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->bringToFront()V

    .line 5284
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/ImageView;->bringToFront()V

    .line 5286
    :cond_1
    iput p1, p0, Lcom/android/camera/CaptureUI;->mLastFocusX:I

    .line 5287
    iput p2, p0, Lcom/android/camera/CaptureUI;->mLastFocusY:I

    .line 5288
    iput p1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchX:I

    .line 5289
    iput p2, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchY:I

    .line 5291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "panwei adjustFocusLayout, x= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", y = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFocusBox = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5292
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v0

    .line 5293
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getMeasuredHeight()I

    move-result v1

    add-int/lit8 p2, p2, 0x0

    .line 5296
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07007f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 5297
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 5298
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12095b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 5302
    div-int/lit8 v0, v0, 0x2

    sub-int v3, p1, v0

    .line 5303
    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p2, v1

    add-int/2addr p1, v0

    const/16 v0, 0x5a

    if-eq p3, v0, :cond_2

    const/16 v1, 0x10e

    if-ne p3, v1, :cond_3

    :cond_2
    mul-int/2addr v2, v0

    add-int/2addr p3, v2

    add-int/2addr p3, v0

    .line 5309
    rem-int/lit16 p3, p3, 0x168

    .line 5311
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusRotateLayout:Landroid/widget/RelativeLayout;

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/widget/RelativeLayout;->setRotation(F)V

    .line 5314
    iget p3, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    int-to-float p3, p3

    iget v0, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    int-to-float v0, v0

    div-float/2addr p3, v0

    .line 5316
    invoke-virtual {p0, p3}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result p3

    .line 5318
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr p2, p3

    .line 5319
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 5320
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isLanguageRtl()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 5321
    iget p2, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    sub-int/2addr p2, p1

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 5323
    :cond_4
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 5325
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private adjustSeekbar(III)V
    .locals 9

    .line 5346
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 5347
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07007f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 5349
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v1

    .line 5350
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result v2

    .line 5351
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getMinExpoValue()I

    move-result v3

    sput v3, Lcom/android/camera/CaptureUI;->MIN_EXPOS_VALUE:I

    .line 5352
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getMaxExpoValue()I

    move-result v3

    sput v3, Lcom/android/camera/CaptureUI;->MAX_EXPOS_VALUE:I

    add-int/lit8 v3, p2, 0x0

    .line 5355
    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 5356
    iget-object v5, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12095b

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    const/16 v7, 0xb4

    const/16 v8, 0x5a

    if-eqz p3, :cond_8

    if-eq p3, v7, :cond_8

    if-ne p3, v6, :cond_0

    goto/16 :goto_4

    :cond_0
    const/16 v6, 0x10e

    if-eq p3, v8, :cond_1

    if-ne p3, v6, :cond_e

    :cond_1
    if-ne p3, v8, :cond_4

    .line 5379
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    mul-int/2addr v5, v8

    add-int/2addr p3, v5

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setRotation(F)V

    .line 5381
    iget p2, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    if-nez p2, :cond_2

    .line 5382
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f07009b

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v4

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 5384
    :goto_0
    div-int/lit8 p3, v1, 0x2

    sub-int v0, v3, p3

    div-int/lit8 v4, v2, 0x2

    sub-int v4, v0, v4

    int-to-float v4, v4

    iget v5, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    int-to-float v5, v5

    add-float/2addr v5, p2

    const/high16 p2, 0x43480000    # 200.0f

    sub-float/2addr v5, p2

    cmpg-float p2, v4, v5

    if-gez p2, :cond_3

    add-int/2addr v3, p3

    add-int/lit8 v3, v3, -0x1e

    goto :goto_3

    :cond_3
    add-int/lit8 v0, v0, 0x1e

    move v3, v0

    goto :goto_3

    :cond_4
    if-ne p3, v6, :cond_7

    const/4 v4, 0x4

    .line 5391
    iget v6, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    if-ne v4, v6, :cond_5

    .line 5392
    iget v0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    goto :goto_1

    .line 5394
    :cond_5
    iget v4, p0, Lcom/android/camera/CaptureUI;->mScreenHeight:I

    sub-int/2addr v4, v0

    add-int/lit16 v0, v4, -0xc8

    .line 5396
    :goto_1
    div-int/lit8 v4, v1, 0x2

    add-int/2addr p2, v4

    div-int/lit8 v6, v2, 0x2

    add-int/2addr p2, v6

    if-ge p2, v0, :cond_6

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1e

    goto :goto_2

    :cond_6
    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1e

    .line 5401
    :goto_2
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    mul-int/2addr v5, v8

    add-int/2addr p3, v5

    rem-int/lit16 p3, p3, 0x168

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setRotation(F)V

    .line 5403
    :cond_7
    :goto_3
    div-int/lit8 v1, v1, 0x2

    sub-int p2, p1, v1

    iput p2, p0, Lcom/android/camera/CaptureUI;->mSeekBarLeft:I

    .line 5404
    div-int/lit8 v2, v2, 0x2

    sub-int p2, v3, v2

    iput p2, p0, Lcom/android/camera/CaptureUI;->mSeekBarTop:I

    add-int/2addr p1, v1

    .line 5405
    iput p1, p0, Lcom/android/camera/CaptureUI;->mSeekBarRight:I

    add-int/2addr v3, v2

    .line 5406
    iput v3, p0, Lcom/android/camera/CaptureUI;->mSeekBarBottom:I

    goto :goto_7

    :cond_8
    :goto_4
    if-eqz p3, :cond_b

    if-ne p3, v6, :cond_9

    goto :goto_5

    :cond_9
    if-ne p3, v7, :cond_d

    .line 5366
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    mul-int/2addr v5, v8

    sub-int/2addr p3, v5

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setRotation(F)V

    .line 5367
    div-int/lit8 p2, v1, 0x2

    sub-int p3, p1, p2

    if-lez p3, :cond_a

    add-int/lit8 p1, p3, 0x1e

    goto :goto_6

    :cond_a
    add-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x1e

    goto :goto_6

    .line 5359
    :cond_b
    :goto_5
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    mul-int/2addr v5, v8

    rsub-int/lit8 p3, v5, 0x0

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setRotation(F)V

    .line 5360
    div-int/lit8 p2, v1, 0x2

    add-int p3, p1, p2

    iget v0, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    if-le p3, v0, :cond_c

    sub-int/2addr p1, p2

    add-int/lit8 p1, p1, 0x1e

    goto :goto_6

    :cond_c
    add-int/lit8 p1, p3, -0x1e

    .line 5373
    :cond_d
    :goto_6
    div-int/lit8 v1, v1, 0x2

    sub-int p2, p1, v1

    iput p2, p0, Lcom/android/camera/CaptureUI;->mSeekBarLeft:I

    .line 5374
    div-int/lit8 v2, v2, 0x2

    sub-int p2, v3, v2

    iput p2, p0, Lcom/android/camera/CaptureUI;->mSeekBarTop:I

    add-int/2addr p1, v1

    .line 5375
    iput p1, p0, Lcom/android/camera/CaptureUI;->mSeekBarRight:I

    add-int/2addr v3, v2

    .line 5376
    iput v3, p0, Lcom/android/camera/CaptureUI;->mSeekBarBottom:I

    .line 5411
    :cond_e
    :goto_7
    iget p1, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    int-to-float p1, p1

    iget p2, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 5413
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result p1

    .line 5415
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p2}, Landroid/widget/SeekBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 5416
    iget p3, p0, Lcom/android/camera/CaptureUI;->mSeekBarTop:I

    add-int/2addr p3, p1

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 5417
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isLanguageRtl()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 5418
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    iget p3, p0, Lcom/android/camera/CaptureUI;->mSeekBarRight:I

    sub-int/2addr p1, p3

    iput p1, p2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_8

    .line 5420
    :cond_f
    iget p1, p0, Lcom/android/camera/CaptureUI;->mSeekBarLeft:I

    iput p1, p2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 5422
    :goto_8
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p0, p2}, Landroid/widget/SeekBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private adjustThumbnailOrientation(I)V
    .locals 1

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 4772
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, 0x42b40000    # 90.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    goto :goto_0

    .line 4775
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, 0x43340000    # 180.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    goto :goto_0

    .line 4769
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, -0x3d4c0000    # -90.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    :goto_0
    return-void
.end method

.method private adjustThumbnailOrientation2(I)V
    .locals 1

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 4787
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, -0x3d4c0000    # -90.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    goto :goto_0

    .line 4790
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, 0x43340000    # 180.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    goto :goto_0

    .line 4784
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 p1, 0x42b40000    # 90.0f

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    :goto_0
    return-void
.end method

.method private animateSlideOut(Landroid/view/View;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 3146
    iget v0, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 3148
    :cond_0
    iput v1, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    .line 3150
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3152
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v2

    const-wide/16 v3, 0x12c

    if-ne v1, v2, :cond_1

    .line 3153
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationXBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3155
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationXBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 3157
    :goto_0
    new-instance p1, Lcom/android/camera/CaptureUI$56;

    invoke-direct {p1, p0}, Lcom/android/camera/CaptureUI$56;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3177
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method private displayDragView(III)V
    .locals 0

    .line 5238
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/CaptureUI;->adjustFocusLayout(III)V

    return-void
.end method

.method private findView()V
    .locals 10

    const-string v0, "findView +"

    const-string v1, "CAM_CaptureUI"

    .line 532
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->inflateCameraCtrlStub()V

    .line 534
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->inflateRenderOverlayStub()V

    .line 536
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->inflateScanBarStub()V

    .line 538
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09007f

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mBottomBloker:Landroid/view/View;

    .line 539
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090381

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTopBloker:Landroid/view/View;

    .line 540
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09009b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    .line 541
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090295

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mPreviewCover:Landroid/widget/ImageView;

    .line 542
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090296

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mPreviewCover2:Landroid/widget/ImageView;

    .line 543
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0902b3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRelightCover:Landroid/widget/ImageView;

    .line 544
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0902b5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RenderOverlay;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    .line 545
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09030a

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ShutterButton;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    .line 546
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0903aa

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    .line 547
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0903ab

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    .line 548
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090395

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTabDeleteTextView:Landroid/widget/TextView;

    .line 549
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0801c4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v2, 0x28

    const/4 v3, 0x0

    .line 550
    invoke-virtual {v0, v3, v3, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 551
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mTabDeleteTextView:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 552
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090152

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTabDeleteFrameLayout:Landroid/widget/FrameLayout;

    .line 553
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    new-instance v2, Lcom/android/camera/CaptureUI$2;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$2;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 562
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    new-instance v2, Lcom/android/camera/CaptureUI$3;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$3;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 570
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0902a1

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/CircleProgressBar;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/4 v2, 0x4

    .line 571
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 572
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f090004

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/tabedit/CameraTabEditView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    .line 573
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f090097

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->cameraControlsLayout:Landroid/widget/FrameLayout;

    .line 574
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f0900b8

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/CircleRotateView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->circleView:Lcom/android/camera/ui/CircleRotateView;

    .line 575
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v4}, Lcom/android/camera/ShutterButton;->setOnShutterButtonListener(Lcom/android/camera/ShutterButton$OnShutterButtonListener;)V

    .line 576
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09030c

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    .line 577
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 578
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09030d

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/TimeLapsButtonView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    .line 579
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090394

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateTextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->tv_longshot:Lcom/android/camera/ui/RotateTextView;

    .line 581
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090099

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    .line 582
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090139

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/FaceView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    .line 583
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0602c3

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    .line 587
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090191

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mInforDetailIcon:Landroid/widget/ImageView;

    .line 588
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090154

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFlashOverlay:Landroid/view/View;

    .line 589
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0900d3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mControlPanelToggleButton:Landroid/widget/ToggleButton;

    .line 590
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09023c

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    .line 591
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0902c5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabFloatingButtonsGroup:Landroid/widget/RelativeLayout;

    .line 592
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09023d

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabInfoIcon:Landroid/widget/ImageView;

    .line 593
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f09023e

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabSettingsIcon:Landroid/widget/ImageView;

    .line 594
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mInforDetailIcon:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/camera/CaptureUI$4;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$4;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 600
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabInfoIcon:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/camera/CaptureUI$5;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$5;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabSettingsIcon:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/camera/CaptureUI$6;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$6;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 624
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    new-instance v2, Lcom/android/camera/CaptureUI$7;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$7;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->setOnCloseListener(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;)V

    .line 646
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initSwitchCamera()V

    .line 647
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initControlPanelToggleButton()V

    .line 649
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-nez v0, :cond_0

    .line 650
    new-instance v0, Lcom/android/camera/ui/PieRenderer;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v2}, Lcom/android/camera/ui/PieRenderer;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    .line 651
    invoke-virtual {v0, p0}, Lcom/android/camera/ui/PieRenderer;->setFucosExposureListener(Lcom/android/camera/ui/PieRenderer$FucosExposureListener;)V

    .line 652
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/RenderOverlay;->addRenderer(Lcom/android/camera/ui/RenderOverlay$Renderer;)V

    .line 655
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-nez v0, :cond_1

    .line 656
    new-instance v0, Lcom/android/camera/ui/ZoomRenderer;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v2}, Lcom/android/camera/ui/ZoomRenderer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    .line 657
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v2, v0}, Lcom/android/camera/ui/RenderOverlay;->addRenderer(Lcom/android/camera/ui/RenderOverlay$Renderer;)V

    .line 660
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    if-nez v0, :cond_2

    .line 661
    new-instance v0, Lcom/android/camera/ui/TrackingFocusRenderer;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-direct {v0, v2, v4, p0}, Lcom/android/camera/ui/TrackingFocusRenderer;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureUI;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    .line 662
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v2, v0}, Lcom/android/camera/ui/RenderOverlay;->addRenderer(Lcom/android/camera/ui/RenderOverlay$Renderer;)V

    .line 664
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTrackingFocusSettingOn()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 665
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    goto :goto_0

    .line 667
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    .line 670
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    if-nez v0, :cond_4

    .line 672
    new-instance v0, Lcom/android/camera/PreviewGestures;

    iget-object v5, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v7, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    iget-object v8, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    move-object v4, v0

    move-object v6, p0

    invoke-direct/range {v4 .. v9}, Lcom/android/camera/PreviewGestures;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/PreviewGestures$SingleTapListener;Lcom/android/camera/ui/ZoomRenderer;Lcom/android/camera/ui/PieRenderer;Lcom/android/camera/ui/TrackingFocusRenderer;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    .line 673
    invoke-virtual {v0, p0}, Lcom/android/camera/PreviewGestures;->setCaptureUI(Lcom/android/camera/CaptureUI;)V

    .line 674
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {v0, v4}, Lcom/android/camera/ui/RenderOverlay;->setGestures(Lcom/android/camera/PreviewGestures;)V

    .line 677
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v0, v4}, Lcom/android/camera/PreviewGestures;->setRenderOverlay(Lcom/android/camera/ui/RenderOverlay;)V

    .line 678
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 679
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->setPreviewGestures(Lcom/android/camera/PreviewGestures;)V

    .line 680
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTrackingFocusSettingOn()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 681
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    goto :goto_1

    .line 683
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    .line 685
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->addQuickZoomView()V

    .line 686
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->addRulerView()V

    .line 687
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initZoomView()V

    .line 688
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09015e

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    .line 689
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportedFrontLightFullWhite()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 690
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setFullWhiteSoftLight(Z)V

    goto :goto_2

    .line 692
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setWHSameCenterSize(Z)V

    .line 693
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    const v4, 0x3f59999a    # 0.85f

    invoke-virtual {v0, v4, v4}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setWHCenterRatio(FF)V

    .line 694
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setCenterRectRoundRadius(I)V

    .line 695
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    const/16 v4, 0xe6

    invoke-virtual {v0, v4}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setBackgroundRectAlpha(I)V

    .line 697
    :goto_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    new-instance v4, Lcom/android/camera/CaptureUI$8;

    invoke-direct {v4, p0}, Lcom/android/camera/CaptureUI$8;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v4}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->setFrontSoftLightListener(Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView$OnFrontSoftLightListener;)V

    .line 719
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->reInitNavigation()V

    .line 721
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->initTabModeInfo(Landroid/content/Context;)V

    .line 722
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->createTabModeDraw(Landroid/content/Context;)V

    .line 723
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initData()V

    .line 724
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v0}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->initModeAction()V

    .line 725
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/tabedit/CameraTabEditView;->setCanEdit(Z)V

    .line 726
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->initUI()V

    .line 727
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->createModeTab()V

    .line 729
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 730
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    .line 731
    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 732
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_4

    .line 733
    :cond_8
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v4, 0x9

    if-eq v0, v4, :cond_a

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 734
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v4, 0x32

    if-ne v0, v4, :cond_9

    goto :goto_3

    .line 737
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_4

    .line 735
    :cond_a
    :goto_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 739
    :goto_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->onCaptureUIFindViewEnd()V

    .line 740
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 741
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/AutoVideoModuleProxy;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_b

    .line 742
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->initVideoShutterButton()V

    :cond_b
    const-string p0, "findView -"

    .line 744
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private getCurrentIntentMode()I
    .locals 0

    .line 2757
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCurrentIntentMode()I

    move-result p0

    return p0
.end method

.method private getFocusIndicator()Lcom/android/camera/ui/FocusIndicator;
    .locals 1

    .line 3730
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTrackingFocusSettingOn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3731
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz v0, :cond_0

    .line 3732
    invoke-virtual {v0}, Lcom/android/camera/ui/PieRenderer;->clear()V

    .line 3734
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    return-object p0

    .line 3737
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/android/camera/ui/FaceView;->faceExists()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    if-nez v0, :cond_3

    .line 3738
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz v0, :cond_2

    .line 3739
    invoke-virtual {v0}, Lcom/android/camera/ui/PieRenderer;->clear()V

    .line 3741
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    goto :goto_0

    .line 3743
    :cond_3
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    :goto_0
    return-object p0
.end method

.method private getScreenHeight()I
    .locals 1

    .line 3068
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3069
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 3070
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-ge p0, v0, :cond_0

    move p0, v0

    :cond_0
    return p0
.end method

.method private getScreenWidth()I
    .locals 1

    .line 3062
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3063
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 3064
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-ge p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    return p0
.end method

.method private handleBackKeyOnMenu()Z
    .locals 2

    .line 3532
    iget v0, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 3533
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->removeFilterMenu(Z)V

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private hideFocsuViewInCenter()V
    .locals 2

    .line 5125
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$69;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$69;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initializeCountDown()V
    .locals 5

    .line 3623
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0900db

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/CountDownView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-nez v0, :cond_0

    .line 3625
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x1

    const v4, 0x7f0c0033

    invoke-virtual {v0, v4, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 3627
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/CountDownView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    .line 3628
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/CountDownView;->setCountDownFinishedListener(Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;)V

    .line 3629
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 3630
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    iget p0, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CountDownView;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method private isCoverMenuUI(II)Z
    .locals 1

    .line 4982
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 4983
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 4984
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 4985
    iget v0, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    sub-int/2addr p1, v0

    if-lt p1, p2, :cond_1

    iget p0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    if-le p0, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isFullScreenRation(F)Z
    .locals 4

    .line 5777
    iget p0, p0, Lcom/android/camera/CaptureUI;->mFullScreeRat:F

    sub-float v0, p0, p1

    float-to-double v0, v0

    const-wide v2, -0x408b851eb851eb85L    # -0.005

    cmpg-double v0, v2, v0

    if-gtz v0, :cond_0

    sub-float/2addr p0, p1

    float-to-double p0, p0

    const-wide v0, 0x3f747ae147ae147bL    # 0.005

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isMoveFocusViewEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 5252
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5254
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 5255
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 5256
    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    const/16 v3, 0x4c

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    if-nez v2, :cond_2

    .line 5257
    :cond_1
    iput v3, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    .line 5258
    iput v3, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    .line 5262
    :cond_2
    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    sub-int v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v4, 0x1

    if-le v2, v4, :cond_3

    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    sub-int v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-lt v2, v3, :cond_4

    :cond_3
    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    sub-int v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v4, :cond_5

    iget v2, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    sub-int v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-ge v2, v3, :cond_5

    :cond_4
    move v1, v4

    .line 5265
    :cond_5
    iput v0, p0, Lcom/android/camera/CaptureUI;->mLastMoveX:I

    .line 5266
    iput p1, p0, Lcom/android/camera/CaptureUI;->mLastMoveY:I

    return v1
.end method

.method private isPicautoModeTextNull()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$clearThumbnailBitmap$0()V
    .locals 1

    .line 1869
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private synthetic lambda$stopVideoBtnAnim$2()V
    .locals 3

    .line 2531
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2532
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v2, 0x7f0801cd

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2534
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$switchPic$1()V
    .locals 3

    .line 2503
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2504
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v2, 0x7f0801cd

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2506
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

.method private layoutSeekBarLocation(IIZ)V
    .locals 2

    if-nez p1, :cond_0

    if-eqz p2, :cond_2

    .line 5078
    :cond_0
    iget v0, p0, Lcom/android/camera/CaptureUI;->mLastFocusX:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/android/camera/CaptureUI;->mLastFocusY:I

    if-ne v0, p2, :cond_1

    if-nez p3, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    if-nez v0, :cond_3

    .line 5080
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "layoutSeekBarLocation in (0,0) or position NOT changed, FocusVisible = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", isOrientchanged = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", isFocusInDraging = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_CaptureUI"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5084
    :cond_3
    iget-object p3, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p3}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p3

    .line 5085
    rem-int/lit16 p3, p3, 0x168

    .line 5086
    iget v0, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    if-eqz v0, :cond_4

    iget v1, p0, Lcom/android/camera/CaptureUI;->mScreenHeight:I

    if-eqz v1, :cond_4

    if-ltz v0, :cond_4

    if-gez v1, :cond_5

    .line 5087
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getScreenWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mScreenWidth:I

    .line 5088
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getScreenHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mScreenHeight:I

    .line 5092
    :cond_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedShowFocusBox()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 5093
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/CaptureUI;->adjustFocusLayout(III)V

    .line 5094
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedWideAngleShowExposure()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/CaptureUI;->adjustSeekbar(III)V

    :cond_7
    return-void
.end method

.method private loadExposView()V
    .locals 2

    .line 4886
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090136

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    .line 4887
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090157

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    .line 4888
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090158

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusRotateLayout:Landroid/widget/RelativeLayout;

    .line 4889
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 4890
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090180

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    .line 4898
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 4900
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->bringToFront()V

    .line 4901
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090181

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    .line 4902
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mExposListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private onFocusedToDisplay()V
    .locals 2

    .line 5141
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getNeedLockAFAE()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5142
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 5143
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5144
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->bringToFront()V

    .line 5146
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 5147
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120955

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    goto :goto_0

    .line 5149
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5150
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 5151
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_5

    .line 5152
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5153
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_5
    :goto_0
    return-void
.end method

.method public static positionMove0(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 2211
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2212
    new-instance v0, Landroid/animation/ObjectAnimator;

    invoke-direct {v0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "translationX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 2213
    new-instance v2, Landroid/animation/ObjectAnimator;

    invoke-direct {v2}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    const-string v2, "translationY"

    invoke-static {p0, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 2214
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2215
    filled-new-array {v1, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0xc8

    .line 2216
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2217
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3d740000    # -70.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x43200000    # 160.0f
    .end array-data
.end method

.method public static positionMove1(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 2221
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2222
    new-instance v0, Landroid/animation/ObjectAnimator;

    invoke-direct {v0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "translationX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 2223
    new-instance v2, Landroid/animation/ObjectAnimator;

    invoke-direct {v2}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    const-string v2, "translationY"

    invoke-static {p0, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 2224
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2225
    filled-new-array {v1, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0xc8

    .line 2226
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2227
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3d740000    # -70.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x43200000    # 160.0f
    .end array-data
.end method

.method public static positionMove2(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 2231
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2232
    new-instance v0, Landroid/animation/ObjectAnimator;

    invoke-direct {v0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "translationX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 2233
    new-instance v2, Landroid/animation/ObjectAnimator;

    invoke-direct {v2}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    const-string v2, "translationY"

    invoke-static {p0, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 2234
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2235
    filled-new-array {v1, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0xc8

    .line 2236
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2237
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3ee00000    # -10.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42480000    # 50.0f
    .end array-data
.end method

.method public static positionMove3(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 2241
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2242
    new-instance v0, Landroid/animation/ObjectAnimator;

    invoke-direct {v0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "translationX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 2243
    new-instance v2, Landroid/animation/ObjectAnimator;

    invoke-direct {v2}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    const-string v2, "translationY"

    invoke-static {p0, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 2244
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2245
    filled-new-array {v1, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0xc8

    .line 2246
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2247
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x41f00000    # 30.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private previewUIDestroyed()V
    .locals 0

    .line 480
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onPreviewUIDestroyed()V

    return-void
.end method

.method private recordingLayoutRotate(I)V
    .locals 1

    .line 3446
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->orientation_flag:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    .line 3448
    :try_start_0
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->orientation_flag:Z

    .line 3449
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->clearAnimation()V

    const/16 v0, 0x10e

    if-ne p1, v0, :cond_0

    .line 3452
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->rotateAni0To90()V

    .line 3453
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->positionMove0(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x5a

    if-ne p1, v0, :cond_1

    .line 3455
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->rotateAni0To90()V

    .line 3456
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->rotateAni180To270()V

    .line 3457
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->positionMove1(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    .line 3459
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->rotateAni90To0()V

    .line 3460
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->sacleAniNarrow()V

    .line 3461
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->sacleAniEnlarge()V

    .line 3462
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->positionMove3(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0xb4

    if-ne p1, v0, :cond_3

    .line 3464
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->rotateAni270To180()V

    .line 3465
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->sacleAniNarrow()V

    .line 3466
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->sacleAniEnlarge()V

    .line 3467
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->positionMove2(Landroid/view/View;)V

    :cond_3
    :goto_0
    const/4 p1, 0x1

    .line 3469
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->orientation_flag:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 3471
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method private scaleTextureInFloatWindow(F)V
    .locals 5

    .line 4377
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 4378
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 4379
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 4380
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 4381
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 4382
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x5a

    const/high16 v4, 0x40000000    # 2.0f

    if-eq v2, v3, :cond_1

    const/16 v3, 0x10e

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 4391
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->determineRatio(F)I

    move-result p1

    if-ne v2, p1, :cond_2

    const/4 p1, 0x0

    .line 4392
    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    sub-int/2addr v1, p1

    .line 4393
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int p1, p1

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    .line 4394
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mTopBloker:Landroid/view/View;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 4395
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mBottomBloker:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    int-to-float p1, v0

    .line 4396
    iget v0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    sub-float/2addr p1, v0

    div-float/2addr p1, v4

    iput p1, p0, Lcom/android/camera/CaptureUI;->translateXInFloatWindow:F

    goto :goto_1

    :cond_1
    :goto_0
    int-to-float v0, v0

    .line 4384
    iput v0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    div-float p1, v0, p1

    .line 4385
    iput p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    div-float v2, p1, v0

    .line 4386
    iput v2, p0, Lcom/android/camera/CaptureUI;->scaleX:F

    int-to-float v2, v1

    div-float v2, v0, v2

    .line 4387
    iput v2, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    div-float v2, p1, v4

    sub-float v2, v0, v2

    div-float/2addr v0, v4

    sub-float/2addr v2, v0

    .line 4388
    iput v2, p0, Lcom/android/camera/CaptureUI;->translateXInFloatWindow:F

    float-to-int v0, p1

    sub-int v0, v1, v0

    .line 4389
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    sub-int/2addr v1, v0

    float-to-int p1, p1

    sub-int/2addr v1, p1

    .line 4390
    iput v1, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    :cond_2
    :goto_1
    return-void
.end method

.method private setHyxZoomSelecterGestureListener()V
    .locals 2

    .line 1518
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    new-instance v1, Lcom/android/camera/CaptureUI$31;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$31;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setScreenBrightness(F)F
    .locals 2

    .line 4252
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 4253
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 4254
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 4255
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 4256
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return v1
.end method

.method private showFirstTimeHelp(II)V
    .locals 0

    .line 0
    return-void
.end method


# virtual methods
.method public OnSeekBarDrawableChanged(Z)V
    .locals 0

    .line 5499
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->displayExposValue()V

    return-void
.end method

.method public addPreviewFrameCallback(Lcom/android/camera/CaptureModule$PreviewFrameListener;)V
    .locals 0

    .line 1800
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mDataCallback:Lcom/android/camera/CaptureModule$PreviewFrameListener;

    return-void
.end method

.method public addQuickZoomView()V
    .locals 2

    .line 1381
    new-instance v0, Lcom/android/camera/ui/QuickZoomText;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/QuickZoomText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1382
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextValue(F)V

    .line 1384
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->cameraControlsLayout:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 1385
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1386
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1387
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$26;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$26;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 1393
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$27;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$27;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1399
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    return-void
.end method

.method public addRulerView()V
    .locals 2

    .line 1347
    new-instance v0, Lcom/android/camera/ui/RulerView;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/RulerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    .line 1348
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    .line 1350
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->cameraControlsLayout:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 1351
    :cond_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1353
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 1355
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    new-instance v1, Lcom/android/camera/CaptureUI$25;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$25;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/RulerView;->setOnValueChangeListener(Lcom/android/camera/ui/OnValueChangeListener;)V

    return-void
.end method

.method public adjustOrientation()V
    .locals 2

    .line 3968
    iget v0, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/CaptureUI;->setOrientation(IZ)V

    return-void
.end method

.method public animateFadeIn(Landroid/view/View;)V
    .locals 2

    .line 3140
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f59999a    # 0.85f

    .line 3141
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 3142
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public animateFlash()V
    .locals 1

    .line 5569
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFlashOverlay:Landroid/view/View;

    invoke-virtual {v0, p0}, Lcom/android/camera/AnimationManager;->startFlashAnimation(Landroid/view/View;)V

    return-void
.end method

.method public animateSlideIn(Landroid/view/View;IZ)V
    .locals 5

    .line 3181
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getOrientation()I

    move-result p0

    if-nez p3, :cond_0

    const/4 p0, 0x0

    .line 3185
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    .line 3188
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/16 v1, 0x10e

    const/16 v2, 0xb4

    const/16 v3, 0x5a

    const/4 v4, 0x1

    if-ne v4, v0, :cond_5

    if-eqz p0, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    goto/16 :goto_0

    .line 3206
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p0

    int-to-float p2, p2

    sub-float p2, p0, p2

    neg-float p2, p2

    .line 3207
    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    .line 3208
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3201
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p0

    int-to-float p2, p2

    add-float/2addr p2, p0

    neg-float p2, p2

    .line 3202
    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 3203
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3196
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p0

    int-to-float p2, p2

    add-float/2addr p2, p0

    neg-float p2, p2

    .line 3197
    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    .line 3198
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3191
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p0

    int-to-float p2, p2

    sub-float p2, p0, p2

    neg-float p2, p2

    .line 3192
    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 3193
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    :cond_5
    if-eqz p0, :cond_9

    if-eq p0, v3, :cond_8

    if-eq p0, v2, :cond_7

    if-eq p0, v1, :cond_6

    goto :goto_0

    .line 3229
    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p0

    int-to-float p2, p2

    sub-float p2, p0, p2

    .line 3230
    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    .line 3231
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3224
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p0

    int-to-float p2, p2

    add-float/2addr p2, p0

    .line 3225
    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 3226
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3219
    :cond_8
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p0

    int-to-float p2, p2

    add-float/2addr p2, p0

    .line 3220
    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    .line 3221
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 3214
    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p0

    int-to-float p2, p2

    sub-float p2, p0, p2

    .line 3215
    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 3216
    invoke-virtual {p3, p0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    :goto_0
    const-wide/16 p0, 0x12c

    .line 3235
    invoke-virtual {p3, p0, p1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public arePreviewControlsVisible()Z
    .locals 0

    .line 3440
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public cancelCountDown()V
    .locals 3

    .line 3639
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-nez v0, :cond_0

    return-void

    .line 3640
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 3641
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 3642
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    invoke-virtual {v0}, Lcom/android/camera/ui/CountDownView;->cancelCountDown()V

    .line 3643
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showUIAfterCountDown()V

    .line 3644
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$61;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$61;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3650
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 3651
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 3652
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v0

    .line 3653
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_hdr_key"

    invoke-virtual {v1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3654
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    :cond_1
    return-void
.end method

.method public cancelFlickerRocordingTime()V
    .locals 2

    .line 4172
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->Recordtimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 4173
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 4174
    iput-object v1, p0, Lcom/android/camera/CaptureUI;->Recordtimer:Ljava/util/Timer;

    .line 4176
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->Recordtimertask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 4177
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 4178
    iput-object v1, p0, Lcom/android/camera/CaptureUI;->Recordtimertask:Ljava/util/TimerTask;

    .line 4180
    :cond_1
    iget v0, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setRecordingTimeTextColor(I)V

    return-void
.end method

.method public cancelPieFocus()Z
    .locals 2

    .line 3866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CONTROL_AF_STATE mIsTouchAF = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3867
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getNeedLockAFAE()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public changeButtonsForControlPanel(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 3013
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/CaptureUI$52;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/camera/CaptureUI$52;-><init>(Lcom/android/camera/CaptureUI;ZI)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public changeCurrentFocusViewLockSt()V
    .locals 5

    .line 5160
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 5161
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/high16 v2, 0x42b40000    # 90.0f

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 5177
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5178
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->bringToFront()V

    .line 5179
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->setNeedLockAFAE(Z)V

    .line 5180
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/CaptureUI;->rotateAni(Landroid/view/View;FF)V

    .line 5181
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120955

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    .line 5182
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, v3}, Lcom/android/camera/CaptureModule;->applySettingsForLockAFAE(Z)V

    goto :goto_0

    .line 5184
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5185
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/camera/CaptureUI;->rotateAni(Landroid/view/View;FF)V

    .line 5186
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_5

    .line 5187
    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureModule;->setNeedLockAFAE(Z)V

    .line 5188
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureModule;->applySettingsForLockAFAE(Z)V

    .line 5190
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_6

    .line 5191
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5192
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_6
    :goto_0
    return-void
.end method

.method public changeRotateToastLayout()V
    .locals 0

    .line 5564
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz p0, :cond_0

    .line 5565
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->changeRotateToastLayout()V

    :cond_0
    return-void
.end method

.method public changeTopControlBar(I)V
    .locals 2

    .line 5791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "changeTopControlBar to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5792
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 5793
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->hideFlash()V

    goto :goto_0

    .line 5795
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    invoke-virtual {p1}, Lcom/android/camera/CameraUI;->showAllTopBarIcon()V

    .line 5797
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    invoke-virtual {p0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    return-void
.end method

.method public cleanUpMenus()V
    .locals 1

    .line 3431
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showUI()V

    .line 3432
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    return-void
.end method

.method public clearFocus()V
    .locals 1

    const/4 v0, 0x0

    .line 3844
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V

    return-void
.end method

.method public clearFocusForExposurebar(Z)V
    .locals 1

    .line 3849
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isNeedClearFocusView:Z

    .line 3850
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/CaptureUI$62;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$62;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public clearThumbnailBitmap()V
    .locals 2

    .line 1869
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda1;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public collapseCameraControls()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public createLevelerView(II)V
    .locals 2

    .line 3244
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v1, "pref_camera2_level_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3245
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/android/camera/CameraUI;->setRegionOfPreview(II)V

    const-string p1, "on"

    .line 3246
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0x32

    if-eq p1, p2, :cond_0

    .line 3247
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraUI;->setLevelerViewVisible(Z)V

    goto :goto_0

    .line 3249
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraUI;->setLevelerViewVisible(Z)V

    :goto_0
    return-void
.end method

.method public createPreviewLine(ILjava/lang/String;)V
    .locals 2

    .line 3238
    iget v0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mPreviewLineWidth:I

    .line 3239
    iget v0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mPreviewLineHeight:I

    .line 3240
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/CaptureUI;->mPreviewLineWidth:I

    int-to-float v1, v1

    iget p0, p0, Lcom/android/camera/CaptureUI;->mPreviewLineHeight:I

    int-to-float p0, p0

    invoke-virtual {v0, p1, p2, v1, p0}, Lcom/android/camera/CameraUI;->createPreviewLine(ILjava/lang/String;FF)V

    return-void
.end method

.method public dismissFrontSoftLight()V
    .locals 2

    .line 1271
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    if-nez v0, :cond_0

    return-void

    .line 1272
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$24;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$24;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public displayExposValue()V
    .locals 1

    .line 5493
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz p0, :cond_0

    .line 5494
    sget v0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method public doShutterAnimation()V
    .locals 0

    .line 0
    return-void
.end method

.method public enableGestures(Z)V
    .locals 1

    .line 2881
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->isModePopupShow()Z

    move-result v0

    .line 2882
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    if-eqz p0, :cond_1

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 2884
    invoke-virtual {p0, p1}, Lcom/android/camera/PreviewGestures;->setEnabled(Z)V

    goto :goto_0

    .line 2886
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/PreviewGestures;->setEnabled(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public enableShutter(Z)V
    .locals 2

    .line 3521
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-eqz v0, :cond_0

    .line 3522
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$60;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$60;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public enableZoom(Z)V
    .locals 2

    .line 2892
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 2893
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/android/camera/PreviewGestures;->setZoomEnabled(Z)V

    .line 2894
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$48;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$48;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public flickerRecordingTime()V
    .locals 7

    const/4 v0, 0x1

    .line 4149
    iput v0, p0, Lcom/android/camera/CaptureUI;->mTimerFlag:I

    .line 4150
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->Recordtimer:Ljava/util/Timer;

    .line 4151
    new-instance v2, Lcom/android/camera/CaptureUI$63;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureUI$63;-><init>(Lcom/android/camera/CaptureUI;)V

    iput-object v2, p0, Lcom/android/camera/CaptureUI;->Recordtimertask:Ljava/util/TimerTask;

    .line 4168
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->Recordtimer:Ljava/util/Timer;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x1f4

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public getBitmapForBlur()Landroid/graphics/Bitmap;
    .locals 9

    .line 4617
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 4620
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v2, 0x7f090168

    .line 4621
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    if-eqz v0, :cond_0

    .line 4623
    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 4625
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    return-object v1

    .line 4630
    :cond_1
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 4631
    iget p0, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    const/high16 v2, 0x41000000    # 8.0f

    div-float/2addr p0, v2

    const/high16 v2, 0x3e000000    # 0.125f

    invoke-virtual {v7, v2, p0}, Landroid/graphics/Matrix;->setScale(FF)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4632
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    move-object v2, v0

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq v0, p0, :cond_2

    .line 4634
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object p0

    :catch_0
    move-exception p0

    .line 4638
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-object v1
.end method

.method public getBottomMargin()I
    .locals 0

    .line 4453
    iget p0, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    return p0
.end method

.method public getCameraIdByZoomState(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_3

    .line 1040
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, -0x1

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "macro"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    goto :goto_0

    :sswitch_1
    const-string p0, "zoom"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :sswitch_2
    const-string p0, "wide"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1042
    :pswitch_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 1048
    :pswitch_1
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 1045
    :pswitch_2
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    :goto_1
    const-string p0, "0"

    :goto_2
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x37aed3 -> :sswitch_2
        0x3923d3 -> :sswitch_1
        0x62d9bcc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getCameraTabEditView()Lcom/android/camera/ui/tabedit/CameraTabEditView;
    .locals 0

    .line 3658
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCameraTabEditView:Lcom/android/camera/ui/tabedit/CameraTabEditView;

    return-object p0
.end method

.method public getCameraUI()Lcom/android/camera/CameraUI;
    .locals 0

    .line 1787
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    return-object p0
.end method

.method public getCircleView()Lcom/android/camera/ui/CircleRotateView;
    .locals 0

    .line 1143
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->circleView:Lcom/android/camera/ui/CircleRotateView;

    return-object p0
.end method

.method public getCountDownView()Lcom/android/camera/ui/CountDownView;
    .locals 0

    .line 3662
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    return-object p0
.end method

.method public getCurrentPicautoMode()I
    .locals 0

    .line 2132
    iget p0, p0, Lcom/android/camera/CaptureUI;->mCurrentPicautoMode:I

    return p0
.end method

.method public getCurrentPreviewRatio()I
    .locals 0

    .line 4442
    iget p0, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    return p0
.end method

.method public getDisplayOrientation()I
    .locals 0

    .line 4006
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result p0

    return p0
.end method

.method public getDisplayRotation()I
    .locals 0

    .line 4002
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getDisplayRotation()I

    move-result p0

    return p0
.end method

.method public getDisplaySize()Landroid/graphics/Point;
    .locals 0

    .line 488
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mDisplaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public getFocusState()I
    .locals 0

    .line 4996
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz p0, :cond_0

    .line 4997
    invoke-virtual {p0}, Lcom/android/camera/ui/PieRenderer;->getState()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFrontSoftLightView()Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;
    .locals 0

    .line 1249
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    return-object p0
.end method

.method public getFucosViewIsShowing()Z
    .locals 3

    .line 5524
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5526
    :cond_0
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getVisibility()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->mZoomStart:Z

    if-ne p0, v2, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v2
.end method

.method public getGLCameraPreview()Lcom/android/camera/deepportrait/GLCameraPreview;
    .locals 0

    .line 3436
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGLSurfaceView:Lcom/android/camera/deepportrait/GLCameraPreview;

    return-object p0
.end method

.method public getGLSurfaceViewContentForThumbnail()Landroid/graphics/Bitmap;
    .locals 9

    .line 4710
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_selfiemirror_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4711
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    if-eqz v1, :cond_a

    .line 4714
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    instance-of v1, v1, Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    if-eqz v1, :cond_0

    .line 4715
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    check-cast v1, Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->getThumbFromSurfaceWithEffect()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    .line 4717
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_0

    .line 4720
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 4722
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    const-string v2, "off"

    .line 4723
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4724
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0x8

    if-eq v2, v5, :cond_2

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4725
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/4 v5, 0x2

    if-eq v2, v5, :cond_2

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4726
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0xb

    if-ne v2, v5, :cond_4

    .line 4727
    :cond_2
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 4728
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v2

    if-ne v2, v4, :cond_4

    .line 4729
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 4730
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation(I)V

    goto :goto_1

    :cond_4
    const-string v2, "on"

    .line 4731
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-ne v0, v4, :cond_5

    .line 4732
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation2(I)V

    .line 4734
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_7

    .line 4735
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation2(I)V

    :cond_7
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4737
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iget-object v7, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/4 v8, 0x1

    move-object v2, v1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eq v1, v0, :cond_8

    .line 4739
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    move-object v1, v0

    .line 4742
    :cond_8
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-nez p0, :cond_9

    .line 4743
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->setThumbPreLoadPic(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_9
    return-object v1

    :catch_0
    move-exception p0

    .line 4747
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public getGesture()Lcom/android/camera/PreviewGestures;
    .locals 0

    .line 528
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    return-object p0
.end method

.method public getMacroView()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 782
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;
    .locals 0

    .line 748
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    return-object p0
.end method

.method public getMoreTabFloatingButtonsGroup()Landroid/view/View;
    .locals 0

    .line 761
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMoreTabFloatingButtonsGroup:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method public getOrientation()I
    .locals 0

    .line 3998
    iget p0, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    return p0
.end method

.method public getPreviewLeftMarginInFloatWindow()I
    .locals 2

    .line 4368
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 4372
    :cond_0
    iget p0, p0, Lcom/android/camera/CaptureUI;->translateXInFloatWindow:F

    float-to-int p0, p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public getPreviewMarginTop()I
    .locals 0

    .line 4033
    iget p0, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    return p0
.end method

.method public getQuickZoomView()Lcom/android/camera/ui/RotateTextView;
    .locals 0

    .line 788
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    return-object p0
.end method

.method public getRecordingTimeText()Landroid/widget/TextView;
    .locals 0

    .line 4184
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getReviewImage()Landroid/widget/ImageView;
    .locals 0

    .line 1790
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getRulerBackground()Landroid/view/View;
    .locals 0

    .line 791
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    return-object p0
.end method

.method public getScaleX()F
    .locals 0

    .line 4445
    iget p0, p0, Lcom/android/camera/CaptureUI;->scaleX:F

    return p0
.end method

.method public getScaleY()F
    .locals 0

    .line 4449
    iget p0, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    return p0
.end method

.method public getShutterBt()Lcom/android/camera/ShutterButton;
    .locals 0

    .line 4100
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    return-object p0
.end method

.method public getSurfaceTexture()Landroid/graphics/SurfaceTexture;
    .locals 2

    .line 3571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSurfaceTexture mSurfaceTexture = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3572
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public getSurfaceViewSize()Landroid/graphics/Point;
    .locals 2

    .line 3961
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 3963
    iget v1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int v1, v1

    iget p0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int p0, p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/Point;->set(II)V

    return-object v0
.end method

.method public getTabContainer()Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 1147
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTabContainer:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public getTabDeleteFrameLayout()Landroid/widget/FrameLayout;
    .locals 0

    .line 769
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTabDeleteFrameLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getTabDeleteTextView()Landroid/widget/TextView;
    .locals 0

    .line 765
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTabDeleteTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getTextureView()Lcom/android/camera/ui/RoundTextureView;
    .locals 0

    .line 4279
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    return-object p0
.end method

.method public getTextureViewContent()Landroid/graphics/Bitmap;
    .locals 9

    .line 4587
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 4589
    :try_start_0
    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4590
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v2

    const v3, 0x7f090165

    .line 4591
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/opengl/GLSurfaceView;

    const v4, 0x7f090168

    .line 4592
    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/TextureView;

    if-eqz v3, :cond_0

    .line 4594
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getGLSurfaceThumbBitmap()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0

    :cond_0
    if-eqz v2, :cond_1

    .line 4597
    invoke-virtual {v2}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    return-object v1

    :cond_2
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4603
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iget-object v7, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    const/4 v8, 0x1

    move-object v2, v0

    .line 4602
    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq v0, p0, :cond_3

    .line 4605
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p0

    :cond_3
    return-object v0

    :catch_0
    move-exception p0

    .line 4610
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    return-object v1
.end method

.method public getTextureViewContentForTakePicture()Landroid/graphics/Bitmap;
    .locals 8

    .line 4754
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4755
    new-instance v6, Landroid/graphics/Matrix;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    invoke-direct {v6, p0}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4757
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x1

    move-object v1, v0

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq v0, p0, :cond_0

    .line 4759
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    move-object v0, p0

    :cond_0
    return-object v0
.end method

.method public getTextureViewContentForThumbnail()Landroid/graphics/Bitmap;
    .locals 9

    .line 4672
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_selfiemirror_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4673
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    if-eqz v1, :cond_8

    .line 4675
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 4676
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    const-string v2, "off"

    .line 4677
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4678
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0x8

    if-eq v2, v5, :cond_0

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4679
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/4 v5, 0x2

    if-eq v2, v5, :cond_0

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 4680
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0xb

    if-ne v2, v5, :cond_2

    .line 4681
    :cond_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 4682
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v2

    if-ne v2, v4, :cond_2

    .line 4683
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 4684
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation(I)V

    goto :goto_0

    :cond_2
    const-string v2, "on"

    .line 4685
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 4686
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-ne v0, v4, :cond_3

    .line 4687
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation2(I)V

    .line 4689
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_5

    .line 4690
    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->adjustThumbnailOrientation2(I)V

    :cond_5
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4693
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iget-object v7, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    const/4 v8, 0x1

    move-object v2, v1

    .line 4692
    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eq v1, v0, :cond_6

    .line 4695
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    move-object v1, v0

    .line 4698
    :cond_6
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-nez p0, :cond_7

    .line 4699
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->setThumbPreLoadPic(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    return-object v1

    :catch_0
    move-exception p0

    .line 4703
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTextureViewContentSmall()Landroid/graphics/Bitmap;
    .locals 9

    .line 4644
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/16 v2, 0x16c

    const/16 v3, 0x110

    .line 4646
    :try_start_0
    invoke-virtual {v0, v3, v2}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4647
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p0

    const v4, 0x7f090168

    .line 4648
    invoke-virtual {p0, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/TextureView;

    if-eqz p0, :cond_0

    .line 4650
    invoke-virtual {p0, v3, v2}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    return-object v1

    .line 4655
    :cond_1
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 4656
    invoke-virtual {v7, p0, p0}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 4658
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    move-object v2, v0

    .line 4657
    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq v0, p0, :cond_2

    .line 4660
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p0

    :cond_2
    return-object v0

    :catch_0
    move-exception p0

    .line 4665
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-object v1
.end method

.method public getTimeLapsButtonView()Lcom/android/camera/ui/TimeLapsButtonView;
    .locals 0

    .line 4113
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    return-object p0
.end method

.method public getToastText()Lcom/android/camera/ui/ToastText;
    .locals 0

    .line 1055
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    return-object p0
.end method

.method public getTopBarMargin(F)I
    .locals 4

    .line 4401
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->determineRatio(F)I

    move-result v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    .line 4403
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 4404
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 4405
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 4406
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 4407
    iget v1, v1, Landroid/graphics/Point;->y:I

    if-le v0, v1, :cond_0

    int-to-float v2, v1

    mul-float/2addr v2, p1

    float-to-int v2, v2

    .line 4409
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    int-to-float v2, v0

    div-float/2addr v2, p1

    float-to-int p1, v2

    .line 4411
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    goto :goto_0

    :cond_0
    int-to-float v2, v1

    div-float/2addr v2, p1

    float-to-int v2, v2

    .line 4414
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    int-to-float v2, v0

    mul-float/2addr v2, p1

    float-to-int p1, v2

    .line 4416
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    .line 4419
    :goto_0
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/CaptureUI;->scaleX:F

    .line 4420
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    int-to-float v0, v1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/CaptureUI;->scaleY:F

    .line 4421
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScreenRatio:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 4422
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f07049d

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    goto :goto_1

    :cond_1
    const/4 v2, 0x4

    if-ne p1, v2, :cond_2

    .line 4424
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f07049c

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    .line 4426
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f07049b

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    goto :goto_1

    :cond_3
    const/4 v2, 0x5

    if-ne p1, v2, :cond_4

    .line 4428
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f07049e

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    .line 4430
    iput p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    .line 4432
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mScaledTexture size = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " x "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " screenHeight = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "CAM_CaptureUI"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4433
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int p1, p1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070169

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    div-int/2addr v2, v0

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusX:I

    .line 4434
    iget p1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int p1, p1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    div-int/2addr v2, v0

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusY:I

    .line 4435
    iget p1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    sub-int/2addr v1, p1

    iget v0, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int v0, v0

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    return p1
.end method

.method public getTrackingFocusRenderer()Lcom/android/camera/ui/TrackingFocusRenderer;
    .locals 0

    .line 484
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    return-object p0
.end method

.method public getTryViewLastImageState()Z
    .locals 2

    .line 5721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getTryViewLastImageState =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/CaptureUI;->mTryViewLastImage:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5722
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->mTryViewLastImage:Z

    return p0
.end method

.method public getVideoBtnPause()Landroid/widget/ImageButton;
    .locals 0

    .line 4105
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    return-object p0
.end method

.method public getVideoBtnPlay()Landroid/widget/ImageButton;
    .locals 0

    .line 4109
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    return-object p0
.end method

.method public getWideZoomView()Lcom/android/camera/ui/RotateTextView;
    .locals 0

    .line 785
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    return-object p0
.end method

.method public getZoomMinValue()F
    .locals 1

    .line 2876
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/ui/ZoomRenderer;->getZoomMinValue(Landroid/content/Context;)F

    move-result p0

    return p0

    .line 2877
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/ui/ZoomRenderer;->getZoomMinValue()F

    move-result p0

    return p0
.end method

.method public getZoomRender()Lcom/android/camera/ui/ZoomRenderer;
    .locals 0

    .line 779
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    return-object p0
.end method

.method public getZoomView()Landroid/view/View;
    .locals 0

    .line 776
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    return-object p0
.end method

.method public hasFaces()Z
    .locals 0

    .line 3751
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/FaceView;->faceExists()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hideBottomWholeUI(Z)V
    .locals 6

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 3346
    :goto_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {v3, v2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 3347
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3348
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0xe

    const/16 v5, 0xb

    if-eq v3, v4, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3349
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x13

    if-eq v3, v4, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3350
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x25

    if-eq v3, v4, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3351
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x20

    if-eq v3, v4, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3352
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eq v3, v5, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3353
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x32

    if-ne v3, v4, :cond_2

    .line 3354
    :cond_1
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 3356
    :cond_2
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    xor-int/lit8 v4, p1, 0x1

    invoke-virtual {v3, v4}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 3357
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    .line 3358
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_1

    .line 3359
    :cond_3
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x1f

    if-eq v3, v4, :cond_4

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3360
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-ne v3, v5, :cond_5

    .line 3361
    :cond_4
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3363
    :cond_5
    :goto_1
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0xc

    if-ne v3, v4, :cond_7

    .line 3364
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->isFrontBokehSupported()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 3365
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 3367
    :cond_6
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3370
    :cond_7
    :goto_2
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v4, :cond_8

    .line 3371
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Lcom/android/camera/CameraActivity;->setBottomBlockVisible(Z)V

    .line 3373
    :cond_8
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isDeepPortraitMode()Z

    move-result v2

    if-nez v2, :cond_a

    .line 3374
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    if-nez p1, :cond_9

    move v0, v1

    :cond_9
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_a
    return-void
.end method

.method public hideCameraControls(Z)V
    .locals 2

    .line 3270
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$57;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$57;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hideFaces()V
    .locals 2

    .line 3755
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 3756
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FaceView;->setBlockDraw(Z)V

    .line 3757
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p0}, Lcom/android/camera/ui/FaceView;->clear()V

    :cond_0
    return-void
.end method

.method public hideLongShotToast()V
    .locals 3

    .line 3726
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x5

    const-wide/16 v1, 0x1e

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public hideModeFirstRunDialog()V
    .locals 0

    .line 3105
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModeFirstRunDialog:Landroid/app/AlertDialog;

    if-eqz p0, :cond_0

    .line 3106
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public hidePreviewCover()V
    .locals 2

    .line 3580
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 3581
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideRecordingTime()V
    .locals 1

    .line 2288
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideRecordingUI()V
    .locals 6

    const-string v0, "CAM_CaptureUI"

    const-string v1, "[MOTOVIDEO] hideRecordingUI: "

    .line 2394
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2396
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x8

    const/16 v2, 0x20

    if-eq v0, v2, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2397
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2399
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f050019

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2401
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2402
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2405
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    .line 2406
    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2409
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraUI;->setTopBarEnableForVideo(Z)V

    .line 2412
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showRecordingTimeWithoutDot()V

    .line 2413
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 2414
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v5, 0x1f

    if-eq v0, v5, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    .line 2415
    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 2416
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2417
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2421
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-eqz v0, :cond_4

    .line 2422
    invoke-virtual {v0, v3}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 2425
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v5, 0x23

    if-eq v0, v2, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2426
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x25

    if-eq v0, v2, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2427
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v5, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2428
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_5

    .line 2430
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2436
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v1, :cond_6

    .line 2437
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 2438
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 2441
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 2442
    invoke-virtual {p0, v4}, Lcom/android/camera/CaptureUI;->setMacroViewVisibility(Z)V

    .line 2443
    invoke-virtual {p0, v4}, Lcom/android/camera/CaptureUI;->setWideZoomViewVisibility(Z)V

    .line 2444
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v1, :cond_7

    .line 2445
    invoke-virtual {p0, v4}, Lcom/android/camera/CaptureUI;->setQuickZoomViewVisibility(Z)V

    .line 2448
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x1e

    if-eq v0, v2, :cond_8

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2449
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v1, :cond_8

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2450
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_8

    .line 2451
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->getCloseButtonView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 2452
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2455
    :cond_8
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v2, :cond_9

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2456
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_9

    .line 2457
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0, v4}, Lcom/android/camera/VideoModuleProxy;->setVideoBeautyViewVisibility(Z)V

    .line 2460
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v5, :cond_a

    .line 2461
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    check-cast p0, Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-virtual {p0, v4}, Lcom/android/camera/DualViewVideoModuleProxy;->setDualViewBottomLayoutVisible(Z)V

    :cond_a
    return-void
.end method

.method public hideRelightCover()V
    .locals 1

    .line 3594
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRelightCover:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    .line 3595
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideReviewImage()V
    .locals 2

    const/4 v0, 0x1

    .line 2011
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->showIntentIconUI(Z)V

    .line 2012
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2013
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public hideSurfaceView()V
    .locals 0

    .line 0
    return-void
.end method

.method public hideToast()V
    .locals 2

    .line 5552
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$70;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$70;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hideToastText()V
    .locals 0

    .line 5643
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/ToastText;->hide()V

    :cond_0
    return-void
.end method

.method public hideUI()V
    .locals 1

    .line 3424
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 3426
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    .line 3427
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/PieRenderer;->setBlockFocus(Z)V

    return-void
.end method

.method public hideUIWhileCountDown()V
    .locals 1

    .line 3254
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideToast()V

    const/4 v0, 0x1

    .line 3255
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V

    .line 3256
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {p0, v0}, Lcom/android/camera/PreviewGestures;->setZoomOnly(Z)V

    return-void
.end method

.method public initControlPanelToggleButton()V
    .locals 2

    .line 2976
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mControlPanelToggleButton:Landroid/widget/ToggleButton;

    new-instance v1, Lcom/android/camera/CaptureUI$50;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$50;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2982
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-ne v0, v1, :cond_0

    .line 2983
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mControlPanelToggleButton:Landroid/widget/ToggleButton;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ToggleButton;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public initDrawableResources()V
    .locals 0

    const p0, 0x7f0800a1

    .line 1151
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnNewShutter:I

    const p0, 0x7f0803d2

    .line 1152
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnSwitchPhotoFacing:I

    const p0, 0x7f0803fb

    .line 1153
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnModeSpecialCamera:I

    const p0, 0x7f08038d

    .line 1154
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnMoreSetting:I

    const p0, 0x7f0803f2

    .line 1155
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFilterFocus:I

    const p0, 0x7f08023c

    .line 1157
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_ON:I

    const p0, 0x7f080236

    .line 1158
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_AUTO:I

    const p0, 0x7f080239

    .line 1159
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_OFF:I

    const p0, 0x7f0803f9

    .line 1160
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_Normal:I

    const p0, 0x7f08020f

    .line 1162
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_ON:I

    const p0, 0x7f080205

    .line 1163
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_AUTO:I

    const p0, 0x7f08020a

    .line 1164
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_OFF:I

    const p0, 0x7f0803f5

    .line 1165
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_Normal:I

    const p0, 0x7f0803f0

    .line 1167
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_OFF:I

    const p0, 0x7f0803f1

    .line 1168
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_ON:I

    const p0, 0x7f0803e0

    .line 1169
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnThumbnail:I

    return-void
.end method

.method public initDrawableResourcesBlack()V
    .locals 0

    const p0, 0x7f0800a2

    .line 1173
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnNewShutter:I

    const p0, 0x7f0803d3

    .line 1174
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnSwitchPhotoFacing:I

    const p0, 0x7f0803fc

    .line 1175
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnModeSpecialCamera:I

    const p0, 0x7f08038d

    .line 1176
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnMoreSetting:I

    const p0, 0x7f0803f3

    .line 1177
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFilterFocus:I

    const p0, 0x7f08023c

    .line 1179
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_ON:I

    const p0, 0x7f080236

    .line 1180
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_AUTO:I

    const p0, 0x7f080239

    .line 1181
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_OFF:I

    const p0, 0x7f0803fa

    .line 1182
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_Normal:I

    const p0, 0x7f080210

    .line 1184
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_ON:I

    const p0, 0x7f080206

    .line 1185
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_AUTO:I

    const p0, 0x7f08020b

    .line 1186
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_OFF:I

    const p0, 0x7f0803f6

    .line 1187
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnFLASH_Normal:I

    const p0, 0x7f0803ee

    .line 1189
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_OFF:I

    const p0, 0x7f0803ef

    .line 1190
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_ON:I

    const p0, 0x7f0803e0

    .line 1191
    sput p0, Lcom/android/camera/CaptureUI;->mDrawableBtnThumbnail:I

    return-void
.end method

.method public initHyxZoomSelecterItem()V
    .locals 6

    const v0, 0x7f080244

    .line 1058
    filled-new-array {v0, v0, v0, v0, v0}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterItemResource:[I

    .line 1065
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f090182

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    .line 1066
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setCurrentHyxZoomLevel(F)V

    .line 1067
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomInflater:Landroid/view/LayoutInflater;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomInflater:Landroid/view/LayoutInflater;

    .line 1068
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_2
    const/4 v0, 0x0

    move v1, v0

    .line 1069
    :goto_0
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterItemResource:[I

    array-length v2, v2

    if-ge v1, v2, :cond_9

    .line 1070
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mHyxZoomInflater:Landroid/view/LayoutInflater;

    const v3, 0x7f0c001c

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090183

    .line 1071
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 1072
    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterItemResource:[I

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1073
    iget v4, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    const/4 v5, 0x4

    if-ne v1, v4, :cond_3

    .line 1074
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 1076
    :cond_3
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    if-eqz v1, :cond_8

    const/4 v3, 0x1

    if-eq v1, v3, :cond_7

    const/4 v3, 0x2

    if-eq v1, v3, :cond_6

    const/4 v3, 0x3

    if-eq v1, v3, :cond_5

    if-eq v1, v5, :cond_4

    goto :goto_2

    .line 1127
    :cond_4
    new-instance v3, Lcom/android/camera/CaptureUI$22;

    invoke-direct {v3, p0}, Lcom/android/camera/CaptureUI$22;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 1116
    :cond_5
    new-instance v3, Lcom/android/camera/CaptureUI$21;

    invoke-direct {v3, p0}, Lcom/android/camera/CaptureUI$21;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 1105
    :cond_6
    new-instance v3, Lcom/android/camera/CaptureUI$20;

    invoke-direct {v3, p0}, Lcom/android/camera/CaptureUI$20;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 1094
    :cond_7
    new-instance v3, Lcom/android/camera/CaptureUI$19;

    invoke-direct {v3, p0}, Lcom/android/camera/CaptureUI$19;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 1083
    :cond_8
    new-instance v3, Lcom/android/camera/CaptureUI$18;

    invoke-direct {v3, p0}, Lcom/android/camera/CaptureUI$18;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1138
    :goto_2
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecterList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_9
    return-void
.end method

.method public initHyxZoomSelecterPosition()V
    .locals 3

    .line 1501
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09009a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    .line 1502
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070189

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1503
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit16 v0, v0, -0x10e

    .line 1506
    :cond_1
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v1, p0, Lcom/android/camera/CaptureUI;->hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    .line 1507
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1508
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1509
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$30;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$30;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1514
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setHyxZoomSelecterRightMargin()V

    return-void
.end method

.method public initQucikZoomPosition()V
    .locals 3

    .line 1403
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->addQuickZoomView()V

    .line 1404
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1406
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit16 v0, v0, -0x10e

    .line 1410
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/TextView;->getTranslationY()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_2

    .line 1411
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 1412
    :cond_2
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v1, p0, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    .line 1413
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1414
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1415
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$28;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$28;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initRecordingText()V
    .locals 5

    .line 3600
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902af

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    if-nez v0, :cond_0

    .line 3602
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x1

    const v4, 0x7f0c00f1

    invoke-virtual {v0, v4, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 3604
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f0902ae

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    .line 3605
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090373

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    .line 3606
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090375

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    .line 3608
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    .line 3609
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0901a9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    :cond_0
    return-void
.end method

.method public initRulerBackgroundPosition()V
    .locals 3

    .line 1638
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902ce

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    .line 1640
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070404

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1641
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iput-object v1, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    .line 1642
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_2

    const/16 v2, 0x51

    .line 1643
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x0

    .line 1644
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1645
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1646
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$34;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$34;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public initRulerViewPosition()V
    .locals 4

    .line 1620
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->addRulerView()V

    .line 1621
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070409

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1622
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07018b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1624
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit16 v1, v1, -0x10e

    .line 1628
    :cond_1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v2, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x51

    .line 1629
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1630
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1631
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$33;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$33;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initSwitchCamera()V
    .locals 3

    .line 2954
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2955
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value of KEY_CAMERA_ID is null? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2956
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    new-instance v1, Lcom/android/camera/CaptureUI$49;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$49;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2969
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->hasBackCamera()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2970
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->hasFrontCamera()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2971
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public initThumbnail()V
    .locals 2

    .line 475
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    if-nez v0, :cond_0

    .line 476
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09022d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ThumbnailImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {v0, p0}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/widget/ImageView;)V

    return-void
.end method

.method public initZoomAndRuler()V
    .locals 0

    .line 1422
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initZoomView()V

    .line 1423
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 1424
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 1425
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    return-void
.end method

.method public initZoomView()V
    .locals 2

    const-string v0, "CAM_CaptureUI"

    const-string v1, "initZoomView"

    .line 846
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 847
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0903d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    .line 848
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    .line 849
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902ce

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    .line 850
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    .line 851
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0901cc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    .line 852
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    new-instance v1, Lcom/android/camera/CaptureUI$11;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$11;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 867
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 868
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0903c7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateTextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    .line 869
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 870
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    new-instance v1, Lcom/android/camera/CaptureUI$12;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$12;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 902
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    new-instance v1, Lcom/android/camera/CaptureUI$13;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$13;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 914
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setOnTouchListener(Landroid/view/View;)Z

    .line 916
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902a5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateTextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    .line 917
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    new-instance v1, Lcom/android/camera/CaptureUI$14;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$14;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 949
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    new-instance v1, Lcom/android/camera/CaptureUI$15;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$15;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 961
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setOnTouchListener(Landroid/view/View;)Z

    .line 962
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setOnTouchListener(Landroid/view/View;)Z

    .line 963
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    .line 964
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$16;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$16;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 970
    :cond_8
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$17;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$17;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public initZoomViewPosition()V
    .locals 3

    .line 1467
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initZoomView()V

    .line 1468
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1470
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit16 v0, v0, -0x10e

    .line 1474
    :cond_1
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getTranslationY()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_2

    .line 1475
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 1476
    :cond_2
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v1, p0, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    .line 1477
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1478
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1479
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$29;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$29;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initializeControlByIntent()V
    .locals 2

    .line 3379
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09022d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ThumbnailImageView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    .line 3380
    new-instance v1, Lcom/android/camera/CaptureUI$58;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$58;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3396
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3397
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const v1, 0x7f080289

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 3398
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    .line 3399
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 3400
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    new-instance v1, Lcom/android/camera/CaptureUI$59;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$59;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public initializeFirstTime()V
    .locals 2

    .line 2839
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v1}, Lcom/android/camera/ShutterButton;->setOnShutterButtonListener(Lcom/android/camera/ShutterButton$OnShutterButtonListener;)V

    .line 2840
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public initializeZoom(I)V
    .locals 2

    .line 2851
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hsh initializeZoom ids = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mZoomRenderer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " mSettingsManager.isZoomSupported(ids) = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    .line 2852
    invoke-virtual {v1, p1}, Lcom/android/camera/SettingsManager;->isZoomSupported(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    .line 2851
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2853
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {v0, p1}, Lcom/android/camera/SettingsManager;->isZoomSupported(I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2856
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {v0, p1}, Lcom/android/camera/SettingsManager;->getMaxZoom(I)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    .line 2857
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p1

    if-eqz p1, :cond_1

    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    .line 2858
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_2

    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    .line 2859
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hsh zoomMax = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2864
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->zoomMax:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/ZoomRenderer;->setZoomMax(F)V

    .line 2866
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    new-instance v0, Lcom/android/camera/CaptureUI$ZoomChangeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/CaptureUI$ZoomChangeListener;-><init>(Lcom/android/camera/CaptureUI;Lcom/android/camera/CaptureUI$1;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/ZoomRenderer;->setOnZoomChangeListener(Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public isCanAutoFrontSoftLight()Z
    .locals 0

    .line 1288
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->mIsAutoFrontSoftLight:Z

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isFrontSoftLightSupported()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isCountingDown()Z
    .locals 0

    .line 3635
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/CountDownView;->isCountingDown()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isExposeBarVisiable()Z
    .locals 0

    .line 5048
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    return p0
.end method

.method public isFocusBoxVisible()Z
    .locals 0

    .line 5706
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFocusValueTextVisible()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isFocusViewInDraging()Z
    .locals 0

    .line 5052
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    return p0
.end method

.method public isFrontSoftFlashModeOn()Z
    .locals 3

    .line 1338
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1339
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_flashmode_key"

    .line 1338
    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    .line 1340
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "torch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1341
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1342
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportedFrontLightFullWhite()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1343
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x1e

    if-ge p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isFrontSoftLight()Z
    .locals 0

    .line 1279
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1280
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->isFrontSoftLightShow()Z

    move-result p0

    return p0
.end method

.method public isKeepStillInFocusRegion(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 5242
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 5244
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    float-to-int p0, p0

    .line 5245
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/16 v1, 0x4c

    sub-int/2addr p0, v1

    .line 5247
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, v1, :cond_1

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public isMoreTabDragViewVisiable()Z
    .locals 0

    .line 752
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    if-eqz p0, :cond_0

    .line 753
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNeedShowFocusBox()Z
    .locals 9

    .line 3821
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v1, "off"

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    const-string v2, "pref_camera2_wide_angle_state_key"

    .line 3822
    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3824
    :goto_0
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 3825
    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v2

    float-to-double v5, v2

    const-wide v7, 0x3fefae147ae147aeL    # 0.99

    sub-double/2addr v5, v7

    const-wide/16 v7, 0x0

    cmpg-double v2, v5, v7

    if-ltz v2, :cond_2

    :cond_1
    const-string v2, "on"

    .line 3826
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v0, v4

    goto :goto_1

    :cond_3
    move v0, v3

    .line 3828
    :goto_1
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0x15

    const/16 v6, 0xc

    if-eq v2, v5, :cond_4

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3829
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0x23

    if-eq v2, v5, :cond_4

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3830
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v6, :cond_4

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3831
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v5, 0x32

    if-lt v2, v5, :cond_5

    :cond_4
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3832
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-ne v2, v6, :cond_6

    :cond_5
    move v3, v4

    :cond_6
    or-int/2addr v0, v3

    .line 3835
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    if-nez p0, :cond_7

    move-object p0, v1

    goto :goto_2

    :cond_7
    const-string v2, "pref_camera2_screen_capture_key"

    .line 3836
    invoke-virtual {p0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3837
    :goto_2
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    and-int/2addr p0, v0

    return p0
.end method

.method public isNeedUpdateThumbnail()Z
    .locals 0

    .line 1295
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->isNeedUpdateThumbnail:Z

    return p0
.end method

.method public isNeedWideAngleShowExposure()Z
    .locals 7

    .line 3801
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 3802
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    float-to-double v3, v0

    const-wide v5, 0x3fefae147ae147aeL    # 0.99

    sub-double/2addr v3, v5

    const-wide/16 v5, 0x0

    cmpg-double v0, v3, v5

    if-ltz v0, :cond_1

    .line 3803
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v3, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "on"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 3804
    :goto_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v4, "pref_camera2_id_key"

    invoke-virtual {v3, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    .line 3805
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x9

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3806
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x22

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3807
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3808
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0xc

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3809
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x1e

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3810
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x20

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3811
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x1f

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3812
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0xe

    if-eq v3, v4, :cond_3

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3813
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/4 v3, 0x2

    if-ne p0, v3, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    or-int p0, v0, v1

    .line 3814
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_screen_capture_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    and-int/2addr p0, v0

    return p0
.end method

.method public isOverControlRegion([I)Z
    .locals 1

    const/4 p0, 0x0

    .line 4037
    aget v0, p1, p0

    const/4 v0, 0x1

    .line 4038
    aget p1, p1, v0

    return p0
.end method

.method public isOverSurfaceView([I)Z
    .locals 5

    const/4 p0, 0x0

    .line 4043
    aget v0, p1, p0

    const/4 v1, 0x1

    .line 4044
    aget v2, p1, v1

    const/4 v3, 0x2

    new-array v3, v3, [I

    aget v4, v3, p0

    aget v3, v3, v1

    sub-int/2addr v0, v4

    .line 4048
    aput v0, p1, p0

    sub-int/2addr v2, v3

    .line 4049
    aput v2, p1, v1

    return v1
.end method

.method public isPreviewMenuBeingShown()Z
    .locals 1

    .line 2938
    iget p0, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isReviewImageVisiable()Z
    .locals 0

    .line 1794
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isShutterButtonProgressVisible()Z
    .locals 0

    .line 5699
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isShutterPressed()Z
    .locals 0

    .line 4076
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    invoke-virtual {p0}, Landroid/widget/ImageView;->isPressed()Z

    move-result p0

    return p0
.end method

.method public isTouchKeepStill(Landroid/view/MotionEvent;FF)Z
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 5274
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p2, p2, v0

    if-gtz p2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    :cond_2
    :goto_0
    return p0
.end method

.method public needUpdateThumbnailFromPreview()Z
    .locals 5

    .line 4223
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result v0

    .line 4224
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v2, "pref_camera2_timer_key"

    invoke-virtual {v1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 4225
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 4229
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v4, "pref_camera2_screen_capture_key"

    invoke-virtual {v3, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "on"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4230
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mModule.mIsShutterClickForCapture = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    iget-boolean v4, v4, Lcom/android/camera/CaptureModule;->mIsShutterClickForCapture:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_CaptureUI"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_1

    .line 4231
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    iget-boolean p0, p0, Lcom/android/camera/CaptureModule;->mIsShutterClickForCapture:Z

    if-nez p0, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    return v1
.end method

.method public onBackPressed()Z
    .locals 4

    .line 3541
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 3542
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    if-eqz v0, :cond_0

    .line 3543
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideTabEdit()V

    .line 3545
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3546
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingModeInformation:Z

    if-ne v0, v2, :cond_1

    .line 3547
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->hideInformationList()V

    goto :goto_0

    .line 3549
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3550
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->firstLines:Ljava/util/List;

    .line 3551
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3552
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    goto :goto_0

    .line 3554
    :cond_3
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :goto_0
    return v2

    .line 3561
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->handleBackKeyOnMenu()Z

    move-result v0

    if-eqz v0, :cond_5

    return v2

    .line 3562
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_6

    return v2

    .line 3563
    :cond_6
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isCameraIdle()Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v1
.end method

.method public onCameraOpened(I)V
    .locals 2

    .line 2762
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isDeepZoom()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2764
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2765
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2766
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_1

    .line 2767
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2771
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {v1, p1}, Lcom/android/camera/SettingsManager;->isZoomSupported(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/PreviewGestures;->setZoomEnabled(Z)V

    .line 2772
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->initializeZoom(I)V

    goto :goto_1

    .line 2768
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setZoomMinValue()V

    .line 2769
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/PreviewGestures;->setZoomEnabled(Z)V

    :goto_1
    return-void
.end method

.method public onDragTouchEvent(II)V
    .locals 4

    .line 5215
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 5216
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5217
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    const/4 v0, 0x1

    .line 5219
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    .line 5223
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    const/16 v0, 0xb4

    goto :goto_0

    :cond_2
    const/16 v0, 0x78

    .line 5226
    :goto_0
    iget v2, p0, Lcom/android/camera/CaptureUI;->mMinFocusX:I

    if-ge p1, v2, :cond_3

    move p1, v2

    .line 5227
    :cond_3
    iget v2, p0, Lcom/android/camera/CaptureUI;->mMaxFocusX:I

    if-le p1, v2, :cond_4

    move p1, v2

    .line 5228
    :cond_4
    iget v2, p0, Lcom/android/camera/CaptureUI;->mMinFocusY:I

    if-ge p2, v2, :cond_5

    move p2, v2

    .line 5229
    :cond_5
    iget v2, p0, Lcom/android/camera/CaptureUI;->mMaxFocusY:I

    sub-int v3, v2, v0

    if-le p2, v3, :cond_6

    sub-int p2, v2, v0

    .line 5231
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/CaptureUI;->displayDragView(III)V

    .line 5232
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 5233
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public onDragTouchEvent(Landroid/view/MotionEvent;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 5211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/CaptureUI;->onDragTouchEvent(II)V

    :cond_0
    return-void
.end method

.method public onFaceDetection([Landroid/hardware/camera2/params/Face;[Lcom/android/camera/ExtendedFace;)V
    .locals 1

    .line 3947
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x32

    if-eq p2, v0, :cond_2

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3948
    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x13

    if-eq p2, v0, :cond_2

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3949
    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x1e

    if-eq p2, v0, :cond_2

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3950
    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x1f

    if-eq p2, v0, :cond_2

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 3951
    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p2

    const/16 v0, 0x20

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 3954
    :cond_0
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p2

    invoke-interface {p2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p2

    .line 3955
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    if-eq p2, v0, :cond_2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v0

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 3956
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FaceView;->setFaces([Landroid/hardware/camera2/params/Face;)V

    if-eqz p1, :cond_2

    .line 3957
    array-length p0, p1

    :cond_2
    :goto_0
    return-void
.end method

.method public onFocusFailed(Z)V
    .locals 0

    .line 3907
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getFocusIndicator()Lcom/android/camera/ui/FocusIndicator;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 3908
    invoke-interface {p0, p1}, Lcom/android/camera/ui/FocusIndicator;->showFail(Z)V

    :cond_0
    return-void
.end method

.method public onFocusStarted()V
    .locals 0

    .line 3892
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getFocusIndicator()Lcom/android/camera/ui/FocusIndicator;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 3893
    invoke-interface {p0}, Lcom/android/camera/ui/FocusIndicator;->showStart()V

    :cond_0
    return-void
.end method

.method public onFocusSucceeded(Z)V
    .locals 2

    .line 3898
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFocusSucceeded, timeout = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3899
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getFocusIndicator()Lcom/android/camera/ui/FocusIndicator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3900
    invoke-interface {v0, p1}, Lcom/android/camera/ui/FocusIndicator;->showSuccess(Z)V

    .line 3901
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onFocusSucceeded()V

    .line 3902
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->onFocusedToDisplay()V

    :cond_1
    return-void
.end method

.method public onFoucsDisappear()V
    .locals 1

    .line 3771
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedWideAngleShowExposure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3772
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->setExposValue(I)V

    :cond_0
    return-void
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    .line 4030
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->onLongPress(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onModuleSelected()V
    .locals 2

    .line 1314
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontSoftLightSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1315
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isFrontSoftFlashModeOn()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_1

    .line 1316
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showFrontSoftLightView()V

    goto :goto_0

    .line 1319
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->dismissFrontSoftLight()V

    .line 1327
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getSmileDetectionAnalyzer()Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1328
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getSmileDetectionAnalyzer()Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/smiledetection/SmileDetectionAnalyzer;->updateEnabled()V

    .line 1332
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getQrCaptureUiManager()Lcom/android/camera/qrcode/QrCaptureUiManager;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1333
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getQrCaptureUiManager()Lcom/android/camera/qrcode/QrCaptureUiManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->updateEnabled()V

    :cond_3
    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 4

    .line 3478
    iput p1, p0, Lcom/android/camera/CaptureUI;->mOrienTationValue:I

    .line 3479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "current = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " last = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CaptureUI;->mOrienTationLastValue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3480
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    if-eqz v0, :cond_0

    .line 3481
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->setOrientation(I)V

    .line 3483
    :cond_0
    iget v0, p0, Lcom/android/camera/CaptureUI;->mOrienTationValue:I

    iget v1, p0, Lcom/android/camera/CaptureUI;->mOrienTationLastValue:I

    if-eq v0, v1, :cond_1

    .line 3484
    iput v0, p0, Lcom/android/camera/CaptureUI;->mOrienTationLastValue:I

    .line 3485
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/ui/RulerView;->changeOrientation()V

    .line 3487
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result v0

    const/16 v1, 0x10e

    const/16 v2, 0x5a

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 3488
    rem-int/lit16 p1, p1, 0x168

    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    add-int/lit8 v0, p1, 0x5a

    add-int/2addr v0, v2

    .line 3491
    rem-int/lit16 v0, v0, 0x168

    .line 3493
    :goto_1
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    int-to-float v0, v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 3496
    :cond_4
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureUI;->recordingLayoutRotate(I)V

    .line 3499
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    if-ne p1, v1, :cond_5

    .line 3502
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvRotateAni0To90()V

    goto :goto_3

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_5
    if-ne p1, v2, :cond_6

    .line 3504
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvRotateAni0To90()V

    .line 3505
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvRotateAni180To270()V

    goto :goto_3

    :cond_6
    if-nez p1, :cond_7

    .line 3507
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvRotateAni90To0()V

    goto :goto_3

    :cond_7
    const/16 v0, 0xb4

    if-ne p1, v0, :cond_8

    .line 3509
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvRotateAni270To180()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 3512
    :goto_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_3
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 3700
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->cancelCountDown()V

    .line 3701
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->collapseCameraControls()Z

    .line 3703
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/ui/FaceView;->clear()V

    .line 3704
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 3705
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    .line 3707
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    invoke-virtual {p0}, Lcom/android/camera/CameraUI;->hideControlPanel()Z

    return-void
.end method

.method public onPreviewFocusChanged(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 4057
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showUI()V

    goto :goto_0

    .line 4059
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideUI()V

    .line 4061
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz v0, :cond_1

    xor-int/lit8 v1, p1, 0x1

    .line 4062
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FaceView;->setBlockDraw(Z)V

    .line 4064
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 4065
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isDeepPortraitMode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 4067
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4069
    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz v0, :cond_4

    xor-int/lit8 v1, p1, 0x1

    .line 4070
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/PieRenderer;->setBlockFocus(Z)V

    :cond_4
    if-nez p1, :cond_5

    .line 4072
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/ui/CountDownView;->cancelCountDown()V

    :cond_5
    return-void
.end method

.method public onScaleStepResize(Z)V
    .locals 1

    .line 4457
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getInAudioRecording()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4458
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->onScaleStepResize(Z)V

    :cond_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 2

    .line 4190
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_id_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pref_camera2_auto_night_scene_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 4201
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f120572

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 4202
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    goto :goto_0

    .line 4206
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 4207
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/CaptureUI$64;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$64;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onSingleTapUp(Landroid/view/View;II)V
    .locals 0

    .line 4025
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/CaptureModule;->onSingleTapUp(Landroid/view/View;II)V

    return-void
.end method

.method public onStartFaceDetection(IZLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 1

    const-string p4, "CAM_CaptureUI"

    const-string v0, "onStartFaceDetection"

    .line 3922
    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3923
    iget-object p4, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Lcom/android/camera/ui/FaceView;->setBlockDraw(Z)V

    .line 3924
    iget-object p4, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p4}, Lcom/android/camera/ui/FaceView;->clear()V

    .line 3925
    iget-object p4, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 3926
    iget-object p4, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p4, p1}, Lcom/android/camera/ui/FaceView;->setDisplayOrientation(I)V

    .line 3927
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/FaceView;->setMirror(Z)V

    .line 3928
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p1, p3}, Lcom/android/camera/ui/FaceView;->setCameraBound(Landroid/graphics/Rect;)V

    .line 3929
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p2}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/FaceView;->setZoom(F)V

    .line 3930
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p0}, Lcom/android/camera/ui/FaceView;->resume()V

    return-void
.end method

.method public onStopFaceDetection()V
    .locals 2

    .line 3939
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 3940
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/FaceView;->setBlockDraw(Z)V

    .line 3941
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {p0}, Lcom/android/camera/ui/FaceView;->clear()V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 4

    const-string p2, "onSurfaceTextureAvailable"

    const-string p3, "CAM_CaptureUI"

    .line 1689
    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1690
    sget-wide v0, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-nez p2, :cond_0

    const-string p2, "[launching time] onSurfaceTextureAvailable"

    .line 1691
    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1693
    :cond_0
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 1694
    iget p2, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    iget p3, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 1696
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onPreviewUIReady()V

    .line 1697
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->findView()V

    const/4 p1, 0x0

    .line 1698
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isPreviewDataBack:Z

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    const-string p1, "CAM_CaptureUI"

    const-string v0, "onSurfaceTextureDestroyed "

    .line 1710
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onPreviewUIDestroyed()V

    const/4 p1, 0x0

    .line 1712
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isPreviewDataBack:Z

    const/4 p0, 0x1

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 1702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSurfaceTextureSizeChanged new size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " x "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_CaptureUI"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    iget p2, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    iget p3, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    const/4 p1, 0x0

    .line 1704
    iput p1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 8

    .line 1721
    iget v0, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    const/4 v1, 0x5

    const/4 v2, 0x1

    const-string v3, "CAM_CaptureUI"

    if-ge v0, v1, :cond_5

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    .line 1722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSurfaceTextureUpdated : firstPreviewFrame = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mCameraState = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    .line 1723
    invoke-virtual {v4}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1722
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1724
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 1725
    iget v0, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    iget v4, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    invoke-virtual {p1, v0, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 1726
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result p1

    if-nez p1, :cond_5

    .line 1727
    iget p1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    const-string v0, "pref_camera2_first_preview_frame_key"

    if-ne p1, v2, :cond_3

    .line 1729
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getRestartSessionFromRatioChangedValue()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    .line 1730
    :cond_0
    sget-wide v4, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-nez p1, :cond_1

    sget-wide v4, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    cmp-long p1, v4, v6

    if-eqz p1, :cond_1

    .line 1731
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/android/camera/CameraActivity;->mStartPreviewEndTime:J

    .line 1732
    sget-wide v6, Lcom/android/camera/CameraActivity;->mStartPreviewStartTime:J

    sub-long/2addr v4, v6

    sput-wide v4, Lcom/android/camera/CameraActivity;->mStartPreviewRunTime:J

    .line 1733
    sget-wide v4, Lcom/android/camera/CameraActivity;->mStartPreviewEndTime:J

    sget-wide v6, Lcom/android/camera/CameraActivity;->mOnCreateStartTime:J

    sub-long/2addr v4, v6

    sput-wide v4, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    .line 1734
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[launching time] startPreview - , runtime = "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v4, Lcom/android/camera/CameraActivity;->mStartPreviewRunTime:J

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1735
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[launching time] launch camera time = "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v5, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1737
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v4, "true"

    invoke-virtual {p1, v0, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1738
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isGTSCaptureIntent()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1739
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isVoiceInteraction()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1740
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/camera/CaptureUI$35;

    invoke-direct {v4, p0}, Lcom/android/camera/CaptureUI$35;-><init>(Lcom/android/camera/CaptureUI;)V

    const-wide/16 v5, 0x7d0

    invoke-virtual {p1, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1748
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAPSService()Lcom/android/camera/APSService;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1750
    invoke-virtual {p1}, Lcom/android/camera/APSService;->initAlgor()V

    .line 1753
    :cond_3
    iget p1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    if-le p1, v2, :cond_4

    .line 1754
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v4, "false"

    invoke-virtual {p1, v0, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1756
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getRestartSessionFromRatioChangedValue()Z

    move-result p1

    if-eqz p1, :cond_5

    iget p1, p0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    if-ne v1, p1, :cond_5

    .line 1757
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    .line 1758
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->setRestartSessionFromRatioChangedValue(Z)V

    .line 1762
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.camera.action.SHORTCUT_VIDEO"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1763
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    instance-of p1, p1, Lcom/android/camera/AutoVideoModuleProxy;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1764
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->initVideoShutterButton()V

    .line 1766
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mDataCallback:Lcom/android/camera/CaptureModule$PreviewFrameListener;

    if-eqz p1, :cond_7

    .line 1767
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    invoke-interface {p1, v0}, Lcom/android/camera/CaptureModule$PreviewFrameListener;->onPreviewFrame(Landroid/view/TextureView;)V

    .line 1769
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getRecordLocation()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->setLocationRecording(Z)V

    .line 1771
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result p1

    if-nez p1, :cond_9

    iget-boolean p1, p0, Lcom/android/camera/CaptureUI;->isPreviewDataBack:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-boolean p1, p1, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez p1, :cond_9

    const-string p1, "onSurfaceTextureUpdated onPreviewDataReady"

    .line 1772
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1774
    iput-boolean v2, p0, Lcom/android/camera/CaptureUI;->isPreviewDataBack:Z

    .line 1775
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onPreviewDataReady()V

    .line 1776
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-nez p1, :cond_8

    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->initializeCountDown()V

    .line 1780
    :cond_8
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v0, "pref_camera2_id_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->onCameraOpened(I)V

    :cond_9
    return-void
.end method

.method public pauseFaceDetection()V
    .locals 0

    .line 0
    return-void
.end method

.method public playFadeIn(Landroid/view/View;)V
    .locals 2

    .line 2552
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    const v0, 0x7f08031d

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    const/4 p0, 0x0

    .line 2553
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 2554
    new-instance p0, Landroid/animation/ObjectAnimator;

    invoke-direct {p0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 p0, 0x2

    new-array v0, p0, [F

    fill-array-data v0, :array_0

    const-string v1, "translationX"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 2555
    new-instance v1, Landroid/animation/ObjectAnimator;

    invoke-direct {v1}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array p0, p0, [F

    fill-array-data p0, :array_1

    const-string v1, "translationY"

    invoke-static {p1, v1, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 2556
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2557
    filled-new-array {v0, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v0, 0x3e8

    .line 2558
    invoke-virtual {p1, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2559
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        -0x3d600000    # -80.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public playFadeOut(Landroid/view/View;)V
    .locals 3

    .line 2563
    new-instance v0, Landroid/animation/ObjectAnimator;

    invoke-direct {v0}, Landroid/animation/ObjectAnimator;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    const-string v2, "translationX"

    invoke-static {p1, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 2564
    new-instance v2, Landroid/animation/ObjectAnimator;

    invoke-direct {v2}, Landroid/animation/ObjectAnimator;-><init>()V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    const-string v2, "translationY"

    invoke-static {p1, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 2565
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 2566
    filled-new-array {v1, p1}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0x5dc

    .line 2567
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 2568
    new-instance p1, Lcom/android/camera/CaptureUI$43;

    invoke-direct {p1, p0}, Lcom/android/camera/CaptureUI$43;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2591
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        -0x3d600000    # -80.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public pressShutterButton()V
    .locals 1

    .line 4080
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4081
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    invoke-virtual {v0}, Landroid/widget/ImageView;->requestFocusFromTouch()Z

    goto :goto_0

    .line 4083
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    invoke-virtual {v0}, Landroid/widget/ImageView;->requestFocus()Z

    .line 4085
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setPressed(Z)V

    return-void
.end method

.method public reInitNavigation()V
    .locals 4

    .line 2787
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2788
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 2789
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070433

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 2790
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07048d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 2791
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v3}, Lcom/android/camera/util/CameraUtil;->isHideNavigationBar(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2792
    div-int/lit8 v3, v0, 0x4

    sub-int/2addr v1, v3

    sub-int/2addr v2, v3

    .line 2796
    :cond_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v3}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    sub-int/2addr v1, v0

    sub-int/2addr v2, v0

    .line 2804
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v3, Lcom/android/camera/CaptureUI$47;

    invoke-direct {v3, p0, v1, v2}, Lcom/android/camera/CaptureUI$47;-><init>(Lcom/android/camera/CaptureUI;II)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public reInitUI()V
    .locals 2

    .line 2777
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTrackingFocusSettingOn()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2778
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    .line 2779
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    goto :goto_0

    .line 2781
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    invoke-virtual {p0, v1}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    :goto_0
    return-void
.end method

.method public reLayout()V
    .locals 2

    .line 5783
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v1, :cond_0

    .line 5784
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x3c

    .line 5785
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 5786
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public removeAndCleanUpFilterMenu()V
    .locals 1

    const/4 v0, 0x0

    .line 3080
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->removeFilterMenu(Z)V

    .line 3081
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->cleanUpMenus()V

    return-void
.end method

.method public removeFilterMenu(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 2943
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFilterLayout:Landroid/view/ViewGroup;

    invoke-direct {p0, p1}, Lcom/android/camera/CaptureUI;->animateSlideOut(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2945
    iput p1, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    .line 2946
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFilterLayout:Landroid/view/ViewGroup;

    if-eqz p1, :cond_1

    .line 2947
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 2948
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mFilterLayout:Landroid/view/ViewGroup;

    :cond_1
    :goto_0
    return-void
.end method

.method public removePreviewFrameCallback()V
    .locals 1

    const/4 v0, 0x0

    .line 1804
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mDataCallback:Lcom/android/camera/CaptureModule$PreviewFrameListener;

    return-void
.end method

.method public resetPauseButton()V
    .locals 2

    .line 4141
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4143
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    const v0, 0x7f080333

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    :cond_0
    return-void
.end method

.method public resetTrackingFocus()V
    .locals 2

    .line 3074
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isTrackingFocusSettingOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3075
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    .line 3076
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTrackingFocusRenderer:Lcom/android/camera/ui/TrackingFocusRenderer;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/TrackingFocusRenderer;->setVisible(Z)V

    :cond_0
    return-void
.end method

.method public resetZoomRender(F)V
    .locals 2

    .line 5648
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$71;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$71;-><init>(Lcom/android/camera/CaptureUI;F)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resumeFaceDetection()V
    .locals 0

    .line 0
    return-void
.end method

.method public rotateAni(Landroid/view/View;FF)V
    .locals 1

    const/4 p0, 0x2

    new-array p0, p0, [F

    const/4 v0, 0x0

    aput p2, p0, v0

    const/4 p2, 0x1

    aput p3, p0, p2

    const-string p2, "rotation"

    .line 5518
    invoke-static {p1, p2, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 p1, 0x320

    .line 5519
    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 5520
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public rotateAni0To90()V
    .locals 2

    .line 2177
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2178
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2179
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public rotateAni180To270()V
    .locals 2

    .line 2183
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2184
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2185
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public rotateAni270To180()V
    .locals 2

    .line 2189
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2190
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2191
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public rotateAni90To0()V
    .locals 2

    .line 2194
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2195
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2196
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x42b40000    # 90.0f
        0x0
    .end array-data
.end method

.method public sacleAni(Landroid/widget/ImageView;)V
    .locals 9

    .line 5510
    new-instance p0, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3fc00000    # 1.5f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3fc00000    # 1.5f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    const-wide/16 v0, 0xc8

    .line 5513
    invoke-virtual {p0, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 5514
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public sacleAniEnlarge()V
    .locals 3

    .line 2205
    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v1, v2}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    const/4 v1, 0x1

    .line 2206
    invoke-virtual {v0, v1}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    const-wide/16 v1, 0xc8

    .line 2207
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 2208
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public sacleAniNarrow()V
    .locals 3

    .line 2199
    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    const/4 v1, 0x1

    .line 2200
    invoke-virtual {v0, v1}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    const-wide/16 v1, 0xc8

    .line 2201
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 2202
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public scrollDragTabRecycleToMoreTab()V
    .locals 0

    .line 773
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    return-void
.end method

.method public setAutoFrontSoftLight(Z)V
    .locals 0

    .line 1291
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->mIsAutoFrontSoftLight:Z

    return-void
.end method

.method public setControlPanelButtonVisible(Z)V
    .locals 2

    .line 1850
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$37;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$37;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setControlPanelToggleButtonPosition(ZZ)V
    .locals 2

    .line 2988
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$51;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/CaptureUI$51;-><init>(Lcom/android/camera/CaptureUI;ZZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCurrentHyxZoomLevel(F)V
    .locals 3

    .line 1486
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getMaxZoom(I)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr p1, v1

    .line 1487
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    div-int/lit8 p1, p1, 0xa

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    const/4 p1, 0x0

    .line 1489
    iput p1, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-lt p1, v1, :cond_1

    if-ge p1, v2, :cond_1

    .line 1491
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-lt p1, v2, :cond_2

    if-ge p1, v1, :cond_2

    .line 1493
    iput v2, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    goto :goto_0

    :cond_2
    const/4 v2, 0x5

    if-lt p1, v1, :cond_3

    if-ge p1, v2, :cond_3

    .line 1495
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    goto :goto_0

    :cond_3
    if-lt p1, v2, :cond_4

    int-to-float p1, p1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_4

    const/4 p1, 0x4

    .line 1497
    iput p1, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    :cond_4
    :goto_0
    return-void
.end method

.method public setCurrentPicautoMode(I)V
    .locals 0

    .line 2136
    iput p1, p0, Lcom/android/camera/CaptureUI;->mCurrentPicautoMode:I

    return-void
.end method

.method public setDrawableIconToReverseColor(Z)V
    .locals 4

    .line 1195
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportedFrontLightFullWhite()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 1197
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initDrawableResourcesBlack()V

    goto :goto_0

    .line 1199
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initDrawableResources()V

    .line 1201
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x1e

    if-ne p1, v0, :cond_2

    .line 1202
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-eqz p1, :cond_4

    const v0, 0x7f0800c0

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_1

    .line 1203
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x1f

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 1206
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-eqz p1, :cond_4

    sget v0, Lcom/android/camera/CaptureUI;->mDrawableBtnNewShutter:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 1208
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v0, 0x7f0900a3

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 1210
    :goto_2
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_e

    .line 1211
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1212
    instance-of v2, v1, Lcom/android/camera/ui/UvFilterIcon;

    if-eqz v2, :cond_6

    .line 1213
    check-cast v1, Lcom/android/camera/ui/UvFilterIcon;

    sget v2, Lcom/android/camera/CaptureUI;->mDrawableBtnFilterFocus:I

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/UvFilterIcon;->setImageResourceAbs(I)V

    goto :goto_3

    .line 1214
    :cond_6
    instance-of v2, v1, Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz v2, :cond_7

    .line 1215
    check-cast v1, Lcom/android/camera/ui/RotateImageView;

    sget v2, Lcom/android/camera/CaptureUI;->mDrawableBtnModeSpecialCamera:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_3

    .line 1216
    :cond_7
    instance-of v2, v1, Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz v2, :cond_8

    .line 1217
    check-cast v1, Lcom/android/camera/ui/RotateImageView;

    sget v2, Lcom/android/camera/CaptureUI;->mDrawableBtnMoreSetting:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_3

    .line 1218
    :cond_8
    instance-of v2, v1, Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v2, :cond_9

    goto :goto_3

    .line 1230
    :cond_9
    instance-of v2, v1, Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v2, :cond_a

    .line 1232
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1233
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v2

    const-string v3, "pref_camera2_flashmode_key"

    .line 1232
    invoke-virtual {v1, v3, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    goto :goto_3

    .line 1235
    :cond_a
    instance-of v2, v1, Lcom/android/camera/ui/AISwitcher;

    if-eqz v2, :cond_c

    .line 1236
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "on"

    .line 1237
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1238
    check-cast v1, Lcom/android/camera/ui/AISwitcher;

    sget v2, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_ON:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_3

    .line 1240
    :cond_b
    check-cast v1, Lcom/android/camera/ui/AISwitcher;

    sget v2, Lcom/android/camera/CaptureUI;->mDrawableBtnAI_OFF:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_3

    .line 1242
    :cond_c
    instance-of v2, v1, Lcom/android/camera/ui/WideAngleIcon;

    if-eqz v2, :cond_d

    .line 1243
    check-cast v1, Lcom/android/camera/ui/WideAngleIcon;

    invoke-virtual {v1}, Lcom/android/camera/ui/WideAngleIcon;->controlWideAngleIcon()V

    :cond_d
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_e
    return-void
.end method

.method public setExposAdd()V
    .locals 3

    .line 4965
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz p0, :cond_0

    .line 4966
    sget v0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 4967
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method public setExposDec()V
    .locals 2

    .line 4973
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz p0, :cond_0

    .line 4974
    sget v0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 4975
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method public setExposureTouchSwipe(IIIIII)V
    .locals 2

    .line 4907
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedWideAngleShowExposure()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 4908
    :cond_0
    iget-boolean p1, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    if-nez p1, :cond_1

    const-string p0, "CAM_CaptureUI"

    const-string p1, "setExposureTouchSwipe, Exposbar invisible"

    .line 4909
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4912
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getDisplayOrientation()I

    move-result p1

    const/4 p2, -0x2

    const/4 v0, 0x2

    if-eqz p1, :cond_9

    const/16 v1, 0x5a

    if-eq p1, v1, :cond_7

    const/16 v1, 0xb4

    if-eq p1, v1, :cond_5

    const/16 v1, 0x10e

    if-eq p1, v1, :cond_3

    .line 4952
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0x4

    if-ge p1, p3, :cond_b

    if-le p6, v0, :cond_2

    .line 4954
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposAdd()V

    goto/16 :goto_0

    :cond_2
    if-ge p6, p2, :cond_b

    .line 4956
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposDec()V

    goto/16 :goto_0

    .line 4943
    :cond_3
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0x4

    if-ge p1, p3, :cond_b

    if-le p5, v0, :cond_4

    .line 4945
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposDec()V

    goto :goto_0

    :cond_4
    if-ge p5, p2, :cond_b

    .line 4947
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposAdd()V

    goto :goto_0

    .line 4925
    :cond_5
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0x4

    if-ge p1, p3, :cond_b

    if-le p6, v0, :cond_6

    .line 4927
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposDec()V

    goto :goto_0

    :cond_6
    if-ge p6, p2, :cond_b

    .line 4929
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposAdd()V

    goto :goto_0

    .line 4934
    :cond_7
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0x4

    if-ge p1, p3, :cond_b

    if-le p5, v0, :cond_8

    .line 4936
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposAdd()V

    goto :goto_0

    :cond_8
    if-ge p5, p2, :cond_b

    .line 4938
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposDec()V

    goto :goto_0

    .line 4916
    :cond_9
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x3

    div-int/lit8 p3, p3, 0x4

    if-ge p1, p3, :cond_b

    if-le p6, v0, :cond_a

    .line 4918
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposAdd()V

    goto :goto_0

    :cond_a
    if-ge p6, p2, :cond_b

    .line 4920
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setExposDec()V

    :cond_b
    :goto_0
    return-void
.end method

.method public setFaceDetectionListener(Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;)V
    .locals 0

    .line 5820
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz p0, :cond_0

    .line 5821
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FaceView;->setFaceDetectionListener(Lcom/android/camera/ui/FaceView$OnFaceDetectionListener;)V

    :cond_0
    return-void
.end method

.method public setFocusExpoViewVisible(Z)V
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 5004
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5005
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    const/4 p1, 0x1

    .line 5007
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    .line 5008
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedWideAngleShowExposure()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5009
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 5011
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    .line 5012
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setRotation(F)V

    .line 5013
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5015
    iget-boolean p1, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getNeedLockAFAE()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->sacleAni(Landroid/widget/ImageView;)V

    .line 5017
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    .line 5018
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 5020
    :cond_3
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz p0, :cond_a

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 5022
    :cond_4
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    .line 5023
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz p1, :cond_5

    .line 5024
    invoke-virtual {p1}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 p1, 0x0

    .line 5025
    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    .line 5027
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_6

    .line 5028
    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setAlpha(F)V

    .line 5029
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 5031
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_7

    .line 5032
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 5034
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    .line 5035
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 5036
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5038
    :cond_8
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz p1, :cond_9

    .line 5039
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 5040
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5042
    :cond_9
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchX:I

    .line 5043
    iput v1, p0, Lcom/android/camera/CaptureUI;->mCurrentTouchY:I

    :cond_a
    :goto_0
    return-void
.end method

.method public setFocusPosition(II)V
    .locals 3

    .line 3873
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/16 v0, 0xb4

    goto :goto_0

    :cond_0
    const/16 v0, 0x78

    .line 3876
    :goto_0
    iget v1, p0, Lcom/android/camera/CaptureUI;->mMinFocusX:I

    if-ge p1, v1, :cond_1

    move p1, v1

    .line 3877
    :cond_1
    iget v1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusX:I

    if-le p1, v1, :cond_2

    move p1, v1

    .line 3878
    :cond_2
    iget v1, p0, Lcom/android/camera/CaptureUI;->mMinFocusY:I

    if-ge p2, v1, :cond_3

    move p2, v1

    .line 3879
    :cond_3
    iget v1, p0, Lcom/android/camera/CaptureUI;->mMaxFocusY:I

    sub-int v2, v1, v0

    if-le p2, v2, :cond_4

    sub-int p2, v1, v0

    .line 3881
    :cond_4
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/PieRenderer;->setFocus(II)V

    const/4 v0, 0x1

    .line 3882
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mIsTouchAF:Z

    .line 3883
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedShowFocusBox()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3884
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->onFocusTouched()V

    .line 3885
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/CaptureUI;->showSeekBarLayout(II)V

    .line 3886
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->setExposValue(I)V

    :cond_5
    return-void
.end method

.method public setFoucsDisappearAlpha(I)V
    .locals 1

    .line 3784
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isNeedShowFocusBox()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->isFocusViewVisible:Z

    if-eqz v0, :cond_3

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    .line 3786
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1

    .line 3787
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setAlpha(F)V

    .line 3789
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 3790
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getNeedLockAFAE()Z

    move-result v0

    if-nez v0, :cond_2

    .line 3791
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_0

    .line 3793
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setFrontSoftLightViewPos(FI)V
    .locals 2

    .line 1252
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    if-nez v1, :cond_0

    return-void

    :cond_0
    const v1, 0x3faa3d71    # 1.33f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_1

    const p1, 0x3faaaaab

    .line 1254
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setPreviewScale(F)V

    .line 1255
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f07049d

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setCenterRectTopOffset(I)V

    goto :goto_0

    .line 1257
    :cond_1
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setPreviewScale(F)V

    .line 1258
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    invoke-virtual {p0, p2}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightDrawView;->setCenterRectTopOffset(I)V

    :goto_0
    return-void
.end method

.method public setHyxZoomSelecterRightMargin()V
    .locals 3

    .line 1549
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setCurrentHyxZoomLevel(F)V

    .line 1550
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 1551
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1552
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 1553
    iget v0, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1557
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070180

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 1558
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07017f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1559
    div-int/lit8 v0, v0, 0x2

    iget v2, p0, Lcom/android/camera/CaptureUI;->mCurrentHyxZoomLevel:I

    add-int/lit8 v2, v2, 0x4

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 1560
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1561
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$32;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$32;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setHyxZoomSelecterVisibility(Z)V
    .locals 0

    .line 1568
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1570
    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1572
    invoke-virtual {p0, p1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setInforDetailIconVisible(Z)V
    .locals 2

    .line 1859
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$38;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$38;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setMacroViewVisibility(Z)V
    .locals 0

    .line 1599
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1600
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setNeedUpdateThumbnail(Z)V
    .locals 0

    .line 1298
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->isNeedUpdateThumbnail:Z

    return-void
.end method

.method public setOnTouchListener(Landroid/view/View;)Z
    .locals 1

    .line 810
    new-instance v0, Lcom/android/camera/CaptureUI$10;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$10;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 842
    iget-boolean p0, p0, Lcom/android/camera/CaptureUI;->intercepted:Z

    return p0
.end method

.method public setOrientation(IZ)V
    .locals 3

    .line 3972
    iput p1, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    .line 3973
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFilterLayout:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 3974
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 3976
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :cond_0
    if-eqz v0, :cond_1

    .line 3978
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 3979
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/RotateLayout;

    .line 3980
    invoke-virtual {v2, p1, p2}, Lcom/android/camera/ui/RotateLayout;->setOrientation(IZ)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 3990
    :cond_1
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-eqz p2, :cond_2

    .line 3991
    invoke-virtual {p2, p1}, Lcom/android/camera/ui/CountDownView;->setOrientation(I)V

    .line 3992
    :cond_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz p0, :cond_3

    .line 3993
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomRenderer;->setOrientation(I)V

    :cond_3
    return-void
.end method

.method public setOrientationToExposureIndicator(I)V
    .locals 2

    .line 5503
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 5504
    iget p1, p0, Lcom/android/camera/CaptureUI;->mLastFocusX:I

    iget v0, p0, Lcom/android/camera/CaptureUI;->mLastFocusY:I

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/CaptureUI;->layoutSeekBarLocation(IIZ)V

    .line 5505
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setPreviewSize(II)Z
    .locals 2

    .line 4268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPreviewSize final :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4269
    iget v0, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 4270
    :goto_1
    iput p1, p0, Lcom/android/camera/CaptureUI;->mPreviewWidth:I

    .line 4271
    iput p2, p0, Lcom/android/camera/CaptureUI;->mPreviewHeight:I

    .line 4273
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz p0, :cond_2

    .line 4274
    invoke-virtual {p0, p1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    :cond_2
    return v0
.end method

.method public setQuickZoomTextValue(F)V
    .locals 3

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p1, v0

    .line 5726
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    .line 5727
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    rem-int/lit8 p1, p1, 0xa

    const-string v1, "x"

    if-nez p1, :cond_0

    .line 5730
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 5732
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5734
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setQuickZoomTextVisibility(Z)V
    .locals 0

    .line 1283
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1284
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setQuickZoomViewVisibility(Z)V
    .locals 0

    .line 1609
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1610
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setRecordingTime(Ljava/lang/String;)V
    .locals 0

    .line 4118
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 4119
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setRecordingTimeTextColor(I)V
    .locals 2

    .line 4133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRecordingTimeTextColor color = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4134
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 4135
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4136
    iput p1, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    return-void
.end method

.method public setRecordingTimeVisibility(Z)V
    .locals 0

    .line 3614
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 3616
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 3618
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setRulerBackgroundPostionBtmSS()V
    .locals 3

    .line 1459
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070402

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1460
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070131

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1461
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1462
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1463
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setRulerBackgroundPostionTopSS()V
    .locals 3

    .line 1451
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070403

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1452
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070131

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1453
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1454
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1455
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setRulerBackgroundVisible(Z)V
    .locals 2

    .line 794
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$9;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$9;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setRulerValue()V
    .locals 6

    .line 1655
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    .line 1656
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->isHighConfigurationCamera()Z

    move-result v1

    .line 1657
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getMaxZoom(I)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    .line 1663
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v5, 0x8

    if-eq v1, v5, :cond_2

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1664
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v5, 0x1e

    if-ne v1, v5, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1665
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1666
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v5, 0x1f

    if-ne v1, v5, :cond_4

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1667
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1668
    :cond_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v5, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v1, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "zoom"

    .line 1669
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/high16 v2, 0x41000000    # 8.0f

    move v3, v4

    goto :goto_1

    :cond_3
    const-string v4, "wide"

    .line 1672
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const v2, 0x3f666666    # 0.9f

    goto :goto_1

    :cond_4
    move v3, v0

    .line 1677
    :goto_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_5

    const/high16 v2, 0x40800000    # 4.0f

    .line 1678
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_6

    const/high16 v2, 0x40000000    # 2.0f

    .line 1681
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_7

    move v0, v3

    goto :goto_2

    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v0

    .line 1683
    :goto_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    if-eqz p0, :cond_8

    invoke-virtual {p0, v0, v3, v2}, Lcom/android/camera/ui/RulerView;->setValue(FFF)V

    :cond_8
    return-void
.end method

.method public setRulerViewVisibility(Z)V
    .locals 0

    .line 1614
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1615
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setShutterButtonProgressVisible(Z)V
    .locals 11

    .line 5665
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    const/16 v0, 0x8

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 5667
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 5668
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070432

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 5669
    new-instance v3, Landroid/view/animation/RotateAnimation;

    const/4 v5, 0x0

    const/high16 v6, 0x43b40000    # 360.0f

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v4, v3

    move v8, v2

    move v10, v2

    invoke-direct/range {v4 .. v10}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v4, 0xfa0

    .line 5670
    invoke-virtual {v3, v4, v5}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    const/4 v4, -0x1

    .line 5671
    invoke-virtual {v3, v4}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    .line 5672
    invoke-virtual {v3, v1}, Landroid/view/animation/RotateAnimation;->setRepeatMode(I)V

    .line 5673
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 5674
    invoke-virtual {v3, v4}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 5675
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mXY = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";mShutterProgress size = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getWidth()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "CAM_CaptureUI"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5676
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5677
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 5678
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 5680
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 5681
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    const-string v2, "pref_camera2_app_exptime_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    mul-int/lit16 v0, v0, 0x3e8

    add-int/lit16 v0, v0, 0x7d0

    goto :goto_0

    :cond_0
    const/16 v0, 0x1770

    .line 5684
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 5686
    :cond_1
    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 5687
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearAnimation()V

    .line 5688
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mShutterProgress:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5689
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 5690
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method public setShutterButtonVisible(Z)V
    .locals 0

    .line 1882
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setSwitcherImageVisible(Z)V
    .locals 2

    .line 1841
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$36;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$36;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setThumbnailImageVisible(Z)V
    .locals 2

    .line 1874
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$39;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$39;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setTimelapseRecordingTime(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 4124
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 4125
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4127
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    if-eqz p0, :cond_1

    .line 4128
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public setTouchControl()V
    .locals 3

    .line 803
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_quick_zoom_key"

    const-string v2, "off"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 804
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_ruler_view_key"

    const-string v2, "on"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 805
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    return-void
.end method

.method public setTransformMatrix()V
    .locals 2

    .line 4283
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->getTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mMatrix:Landroid/graphics/Matrix;

    .line 4284
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTextureView:Lcom/android/camera/ui/RoundTextureView;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->getTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbailMatrix:Landroid/graphics/Matrix;

    .line 4285
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$65;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$65;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setUriUpdateStatus(Z)V
    .locals 0

    .line 5713
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->mUriUpdateDone:Z

    return-void
.end method

.method public setVideoBtnPlayVisible(Z)V
    .locals 0

    .line 1885
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setVideoSnapshotBtnVisible(Z)V
    .locals 2

    .line 2466
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2467
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x26

    if-ge v0, v1, :cond_0

    .line 2468
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$42;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureUI$42;-><init>(Lcom/android/camera/CaptureUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public setWideZoomViewVisibility(Z)V
    .locals 0

    .line 1604
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 1605
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setZoomLayoutVisibility(Z)V
    .locals 4

    .line 1576
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v1, 0x1f

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 1577
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/TimeLapsVideoModuleProxy;->getSeekBarControlUIVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    move p1, v3

    goto :goto_1

    .line 1580
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 1581
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ManualPhotoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/ManualPhotoModuleProxy;->isSeekbarShown()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1585
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCameraUI:Lcom/android/camera/CameraUI;

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->isControlPanelShow()Z

    move-result v0

    if-eqz v0, :cond_2

    move p1, v3

    .line 1588
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    if-eqz v0, :cond_5

    .line 1591
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    if-eqz v0, :cond_3

    .line 1592
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    move v0, v3

    .line 1594
    :goto_2
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    if-eqz p1, :cond_4

    if-nez v0, :cond_4

    move v2, v3

    :cond_4
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method public setZoomMinValue()V
    .locals 0

    .line 2870
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz p0, :cond_0

    .line 2871
    invoke-virtual {p0}, Lcom/android/camera/ui/ZoomRenderer;->setZoomMinValue()V

    :cond_0
    return-void
.end method

.method public setZoomPostionBtmSS()V
    .locals 4

    .line 1440
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070134

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1441
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070132

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1442
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x51

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1443
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1444
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1446
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1447
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setZoomPostionTopSS()V
    .locals 4

    .line 1429
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070135

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1430
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070133

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1431
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x51

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1432
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1433
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1435
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1436
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setZoomTextValue(F)V
    .locals 10

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    const/high16 v1, 0x41200000    # 10.0f

    if-lez v0, :cond_0

    mul-float/2addr v1, p1

    .line 5742
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    .line 5743
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    rem-int/lit8 v1, v1, 0xa

    goto :goto_0

    :cond_0
    mul-float/2addr v1, p1

    float-to-int v0, v1

    .line 5745
    div-int/lit8 v1, v0, 0xa

    .line 5746
    rem-int/lit8 v0, v0, 0xa

    move v9, v1

    move v1, v0

    move v0, v9

    .line 5748
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "macro"

    .line 5749
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "."

    if-eqz v3, :cond_2

    if-nez v1, :cond_1

    .line 5751
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 5753
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v3, "x"

    if-nez v1, :cond_3

    .line 5757
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 5759
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5762
    :goto_1
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v1

    if-eqz v1, :cond_5

    float-to-double v3, p1

    const-wide v5, 0x3feff7ced916872bL    # 0.999

    sub-double v5, v3, v5

    const-wide/16 v7, 0x0

    cmpl-double p1, v5, v7

    if-lez p1, :cond_4

    const-string p1, "zoom"

    .line 5763
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 5764
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5765
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string p1, "0.5"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_4
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    cmpg-double p1, v3, v7

    if-gtz p1, :cond_6

    const-string p1, "wide"

    .line 5766
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 5767
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5768
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string p1, "1"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 5771
    :cond_5
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public showAIDetectedIcon()V
    .locals 0

    .line 0
    return-void
.end method

.method public showASDLabel(IZ)V
    .locals 0

    .line 0
    return-void
.end method

.method public showAlertLocationDialog()V
    .locals 6

    .line 3129
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "location_dialog_show"

    const/4 v2, 0x1

    .line 3130
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "sdcard_after_location_dialog_show"

    const/4 v5, 0x0

    .line 3131
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    if-eqz v3, :cond_0

    .line 3133
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3134
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_recordlocation_key"

    const-string v3, "on"

    invoke-virtual {v0, v1, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3135
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/CaptureModule;->setLocationRecording(Z)V

    :cond_0
    return-void
.end method

.method protected showCapturedImageForReview([BI)V
    .locals 13

    const/4 v0, 0x1

    .line 1889
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V

    .line 1893
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    .line 1894
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v0

    .line 1895
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 1896
    new-instance v1, Lcom/android/camera/CaptureUI$DecodeImageForReview;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/CaptureUI$DecodeImageForReview;-><init>(Lcom/android/camera/CaptureUI;[BI)V

    iput-object v1, p0, Lcom/android/camera/CaptureUI;->mDecodeTaskForReview:Lcom/android/camera/CaptureUI$DecodeImageForReview;

    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Void;

    .line 1897
    invoke-virtual {v1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1898
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09029d

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    .line 1899
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902be

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    .line 1900
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f0902bf

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    .line 1901
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09010e

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    .line 1902
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v1, 0x7f09008c

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    .line 1903
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1904
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1905
    invoke-virtual {p0, p1, p1}, Lcom/android/camera/CaptureUI;->setControlPanelToggleButtonPosition(ZZ)V

    const p2, 0x7f120665

    const/16 v1, 0x2d0

    if-eqz v0, :cond_0

    .line 1909
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120664

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3c0

    const/16 v3, 0x1b8

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 1913
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120663

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x500

    const/16 v3, 0x12c

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 1917
    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x640

    const/16 v3, 0xd2

    goto :goto_0

    :cond_2
    move v1, p1

    move v2, v1

    move v3, v2

    .line 1923
    :goto_0
    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 1924
    iget-object v5, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 1925
    iget-object v6, p0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 1926
    iget-object v7, p0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 1927
    iget v8, p0, Lcom/android/camera/CaptureUI;->mAspectRatio:F

    invoke-virtual {p0, v8}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v8

    .line 1928
    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v9

    if-eqz v9, :cond_4

    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v9}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 1929
    iget v8, p0, Lcom/android/camera/CaptureUI;->mAspectRatio:F

    invoke-direct {p0, v8}, Lcom/android/camera/CaptureUI;->scaleTextureInFloatWindow(F)V

    .line 1930
    iget v8, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    .line 1932
    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v9}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v9

    const/16 v10, 0x5a

    if-eq v9, v10, :cond_3

    const/16 v10, 0x10e

    if-ne v9, v10, :cond_4

    .line 1934
    :cond_3
    iget v1, p0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int v1, v1

    .line 1935
    iget v2, p0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int v2, v2

    :cond_4
    mul-int/lit8 v1, v1, 0xb

    .line 1938
    div-int/lit8 v9, v1, 0xc

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    mul-int/lit8 v2, v2, 0xb

    .line 1939
    div-int/lit8 v10, v2, 0xc

    iput v10, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    add-int/lit8 v8, v8, 0x66

    .line 1940
    iput v8, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1941
    iget v11, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    add-int/lit8 v11, v11, -0x66

    iput v11, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    const/16 v11, 0x11

    .line 1942
    iput v11, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1943
    iget-object v12, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {v12, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1945
    iput v9, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1946
    iput v10, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1947
    iput v8, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1948
    iget v9, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    add-int/lit8 v9, v9, -0x66

    iput v9, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1949
    iput v11, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1950
    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v9, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_5

    .line 1952
    iget-object v9, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v9}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 1953
    div-int/lit8 v1, v1, 0xd

    iput v1, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1954
    div-int/lit8 v2, v2, 0xd

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1955
    iput v8, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1956
    iget p2, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    add-int/lit8 p2, p2, -0x66

    iput p2, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1957
    iput v11, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1958
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1960
    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1961
    iput v2, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1962
    iput v8, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1963
    iget p2, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    add-int/lit8 p2, p2, -0x66

    iput p2, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1964
    iput v11, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1965
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1968
    :cond_5
    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1969
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1971
    iput v3, v7, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1972
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {p2, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1974
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    new-instance v0, Lcom/android/camera/CaptureUI$40;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$40;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1981
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    new-instance v0, Lcom/android/camera/CaptureUI$41;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureUI$41;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1994
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->getCurrentIntentMode()I

    move-result p2

    if-eqz p2, :cond_7

    .line 1995
    iget p2, p0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_6

    .line 1996
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->removeFilterMenu(Z)V

    .line 1998
    :cond_6
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1999
    iget-object p2, p0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2000
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->showIntentIconUI(Z)V

    .line 2001
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    :cond_7
    return-void
.end method

.method public showFaces()V
    .locals 1

    .line 3763
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 3764
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/FaceView;->setBlockDraw(Z)V

    :cond_0
    return-void
.end method

.method public showFirstTimeHelp()V
    .locals 4

    .line 4010
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "help_menu"

    .line 4011
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4013
    iget v1, p0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    iget v3, p0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    invoke-direct {p0, v1, v3}, Lcom/android/camera/CaptureUI;->showFirstTimeHelp(II)V

    .line 4014
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    .line 4015
    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 4016
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public showFocusBoxInCenter()V
    .locals 3

    .line 5099
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5100
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 5101
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5103
    :cond_2
    iget v0, p0, Lcom/android/camera/CaptureUI;->mFocusCenterX:I

    iget v2, p0, Lcom/android/camera/CaptureUI;->mFocusCenterY:I

    invoke-direct {p0, v0, v2, v1}, Lcom/android/camera/CaptureUI;->adjustFocusLayout(III)V

    .line 5104
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x3

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public showFrontSoftLightView()V
    .locals 2

    .line 1262
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontSoftLightView:Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    if-nez v0, :cond_0

    return-void

    .line 1263
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$23;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$23;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showIntentIconUI(Z)V
    .locals 1

    .line 2005
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    .line 2006
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 2007
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, p1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 2008
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setTopBarUIVisible(Z)V

    return-void
.end method

.method public showLongShotToast(I)V
    .locals 2

    .line 3721
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public showModeFirstRunDialog(IILjava/lang/String;)V
    .locals 3

    .line 3084
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x1

    .line 3085
    invoke-interface {v0, p3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3087
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3088
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3089
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureUI$53;

    invoke-direct {p2, p0, v0, p3}, Lcom/android/camera/CaptureUI$53;-><init>(Lcom/android/camera/CaptureUI;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const p3, 0x7f12015f

    .line 3090
    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3101
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/CaptureUI;->mModeFirstRunDialog:Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method public showOpenCameraTipDialog()V
    .locals 3

    .line 3110
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12094e

    .line 3111
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f12094d

    .line 3112
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureUI$54;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$54;-><init>(Lcom/android/camera/CaptureUI;)V

    const v2, 0x7f12015f

    .line 3113
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3120
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 3121
    new-instance v1, Lcom/android/camera/CaptureUI$55;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$55;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method public showPicautoMode(I)V
    .locals 0

    .line 0
    return-void
.end method

.method public showPreviewCover()V
    .locals 1

    .line 3576
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPreviewCover:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showProToast(Ljava/lang/String;)V
    .locals 5

    .line 5601
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_0

    .line 5602
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5603
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    .line 5605
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RotateTextToast showSettingToast mOrientation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5607
    new-instance v0, Lcom/android/camera/ui/RotateTextToast;

    iget-object v2, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    invoke-direct {v0, v2, p1, v3}, Lcom/android/camera/ui/RotateTextToast;-><init>(Landroid/app/Activity;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    .line 5608
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 v0, 0x2

    const-string v2, "torch"

    const-string v3, "pref_camera2_flashmode_key"

    const-string v4, "on"

    if-ne p1, v0, :cond_2

    .line 5609
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 5610
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 5611
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p1}, Lcom/android/camera/ui/RotateTextToast;->useProTopMargin()V

    const-string p1, "Qiaoxueping debug for showProToast useFilterTopMargin>>>>"

    .line 5612
    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 5615
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getAutoHDRDetectResult()Z

    move-result p1

    if-nez p1, :cond_4

    .line 5616
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 5617
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5618
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x13

    if-ne p1, v0, :cond_3

    .line 5619
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_macro_flashmode_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 5620
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    const-string v2, "pref_camera2_video_flashmode_key"

    invoke-virtual {p1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5621
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5622
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x32

    if-eq p1, v0, :cond_5

    .line 5623
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p1}, Lcom/android/camera/ui/RotateTextToast;->useTopMargin()V

    const-string p1, "Qiaoxueping debug for showProToast useTopMargin>>>>"

    .line 5624
    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5627
    :cond_5
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->show()V

    return-void
.end method

.method protected showRecordVideoForReview(Landroid/graphics/Bitmap;)V
    .locals 16

    move-object/from16 v0, p0

    .line 2619
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/CaptureUI;->getCurrentIntentMode()I

    move-result v1

    if-eqz v1, :cond_7

    .line 2620
    iget v1, v0, Lcom/android/camera/CaptureUI;->mFilterMenuStatus:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 2621
    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureUI;->removeFilterMenu(Z)V

    .line 2626
    :cond_0
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    .line 2627
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v1

    .line 2628
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v4, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v2, v4, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 2629
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09029d

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    .line 2630
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 2631
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f0902be

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    .line 2632
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f0902bf

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    .line 2633
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09010e

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    .line 2634
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09008c

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    .line 2635
    iget-object v2, v0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v4, 0x7f09029e

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/android/camera/CaptureUI;->mReviewPlayButton:Landroid/widget/ImageView;

    const v2, 0x7f120665

    const/16 v4, 0x2d0

    if-eqz v1, :cond_1

    .line 2637
    iget-object v5, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120664

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x3c0

    const/16 v6, 0x1b8

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 2641
    iget-object v5, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120663

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x500

    const/16 v6, 0x12c

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 2645
    iget-object v5, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x640

    const/16 v6, 0xd2

    goto :goto_0

    :cond_3
    const/16 v4, 0x120

    const/16 v5, 0x160

    const/16 v6, 0x21c

    .line 2656
    :goto_0
    iget-object v7, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 2657
    iget-object v8, v0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v8}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 2658
    iget-object v9, v0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {v9}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 2659
    iget-object v10, v0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {v10}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Landroid/widget/FrameLayout$LayoutParams;

    .line 2660
    iget v11, v0, Lcom/android/camera/CaptureUI;->mAspectRatio:F

    invoke-virtual {v0, v11}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v11

    .line 2661
    iget-object v12, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/16 v13, 0x5a

    if-eqz v12, :cond_5

    invoke-virtual {v12}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v12, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v12}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 2662
    iget v11, v0, Lcom/android/camera/CaptureUI;->mAspectRatio:F

    invoke-direct {v0, v11}, Lcom/android/camera/CaptureUI;->scaleTextureInFloatWindow(F)V

    .line 2663
    iget v11, v0, Lcom/android/camera/CaptureUI;->mTopMargin:I

    .line 2664
    iget-object v12, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v12}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v12

    if-eq v12, v13, :cond_4

    const/16 v14, 0x10e

    if-ne v12, v14, :cond_5

    .line 2666
    :cond_4
    iget v4, v0, Lcom/android/camera/CaptureUI;->mScaledTextureHeight:F

    float-to-int v4, v4

    .line 2667
    iget v5, v0, Lcom/android/camera/CaptureUI;->mScaledTextureWidth:F

    float-to-int v5, v5

    :cond_5
    mul-int/lit8 v4, v4, 0xb

    .line 2670
    div-int/lit8 v12, v4, 0xc

    iput v12, v7, Landroid/widget/FrameLayout$LayoutParams;->width:I

    mul-int/lit8 v5, v5, 0xb

    .line 2671
    div-int/lit8 v14, v5, 0xc

    iput v14, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    add-int/2addr v11, v13

    .line 2672
    iput v11, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2673
    iget v15, v0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    sub-int/2addr v15, v13

    iput v15, v7, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    const/16 v15, 0x11

    .line 2674
    iput v15, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2675
    iget-object v3, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2677
    iput v12, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 2679
    iput v14, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 2680
    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2681
    iget v3, v0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    sub-int/2addr v3, v13

    iput v3, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2683
    iput v15, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2684
    iget-object v3, v0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v1, :cond_6

    .line 2686
    iget-object v3, v0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2687
    div-int/lit8 v4, v4, 0xd

    iput v4, v7, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 2688
    div-int/lit8 v5, v5, 0xd

    iput v5, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 2689
    iput v11, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2690
    iget v1, v0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    sub-int/2addr v1, v13

    iput v1, v7, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2691
    iput v15, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2692
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2694
    iput v4, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 2695
    iput v5, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 2696
    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2697
    iget v1, v0, Lcom/android/camera/CaptureUI;->mBottomMargin:I

    sub-int/2addr v1, v13

    iput v1, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2698
    iput v15, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2699
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v1, v8}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2702
    :cond_6
    iput v6, v9, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2703
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2705
    iput v6, v10, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 2706
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2708
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/camera/CaptureUI$45;

    invoke-direct {v2, v0}, Lcom/android/camera/CaptureUI$45;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2719
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/camera/CaptureUI$46;

    invoke-direct {v2, v0}, Lcom/android/camera/CaptureUI$46;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2731
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2732
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewImage:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2733
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mPreviewLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2734
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewPlayButton:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2735
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewDoneButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2736
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewRetakeButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2738
    iget-object v1, v0, Lcom/android/camera/CaptureUI;->mReviewImageBacground:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2739
    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->showIntentIconUI(Z)V

    .line 2740
    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 2741
    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomViewVisibility(Z)V

    .line 2742
    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    :cond_7
    return-void
.end method

.method public showRecordingTimeWithoutDot()V
    .locals 2

    .line 2273
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2274
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-ge v0, v1, :cond_1

    const-string v0, "00:00"

    .line 2275
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setRecordingTime(Ljava/lang/String;)V

    .line 2276
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2277
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 2278
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2279
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2282
    :cond_0
    iget v0, p0, Lcom/android/camera/CaptureUI;->mOrienTationValue:I

    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->recordingLayoutRotate(I)V

    :cond_1
    return-void
.end method

.method public showRecordingUI()V
    .locals 6

    const-string v0, "[MOTOVIDEO] showRecordingUI: "

    const-string v1, "CAM_CaptureUI"

    .line 2292
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2294
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraUI;->setTopBarEnableForVideo(Z)V

    const-string v0, "00:00"

    .line 2296
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setRecordingTime(Ljava/lang/String;)V

    .line 2298
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2300
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeView:Landroid/widget/TextView;

    const v4, 0x7f080333

    invoke-virtual {v3, v4, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 2302
    :cond_0
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mRecordingTimeRect:Landroid/view/View;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2303
    :cond_1
    iget v3, p0, Lcom/android/camera/CaptureUI;->mTimeRecordColor:I

    invoke-virtual {p0, v3}, Lcom/android/camera/CaptureUI;->setRecordingTimeTextColor(I)V

    .line 2304
    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x1f

    if-ne v3, v4, :cond_6

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    if-eqz v3, :cond_6

    .line 2307
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v4, "pref_camera2_timelapse_value_key"

    invoke-virtual {v3, v4, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0"

    .line 2308
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v3, "4"

    goto :goto_0

    :cond_2
    const-string v4, "1"

    .line 2309
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "8"

    goto :goto_0

    :cond_3
    const-string v4, "2"

    .line 2310
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v3, "16"

    goto :goto_0

    :cond_4
    const-string v4, "3"

    .line 2311
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v3, "32"

    .line 2312
    :cond_5
    :goto_0
    iget-object v4, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2313
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "| "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "X"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2314
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapselTime:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2315
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimelapseX:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2320
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 2322
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mThumbnail:Lcom/android/camera/ui/ThumbnailImageView;

    const/16 v3, 0x8

    if-eqz v0, :cond_7

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 2324
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFrontBackSwitcher:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_8

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2326
    :cond_8
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v4, 0x22

    const/16 v5, 0x1e

    if-eq v0, v5, :cond_9

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2327
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v4, :cond_9

    .line 2328
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_9

    .line 2329
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->getCloseButtonView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 2330
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2334
    :cond_9
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v5, :cond_a

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2335
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_a

    .line 2336
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0, v2}, Lcom/android/camera/VideoModuleProxy;->setVideoBeautyViewVisibility(Z)V

    .line 2345
    :cond_a
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v3, 0x20

    if-eq v0, v3, :cond_b

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2346
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v4, :cond_b

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2347
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/VideoModuleProxy;

    if-eqz v0, :cond_b

    .line 2348
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/VideoModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/VideoModuleProxy;->getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;

    move-result-object v0

    .line 2349
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2360
    :cond_b
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v3, 0x23

    if-ne v0, v3, :cond_c

    .line 2361
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/DualViewVideoModuleProxy;

    invoke-virtual {v0, v2}, Lcom/android/camera/DualViewVideoModuleProxy;->setDualViewBottomLayoutVisible(Z)V

    .line 2364
    :cond_c
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->recordingLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    .line 2365
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->clearAnimation()V

    .line 2367
    :cond_d
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRootView:Landroid/view/View;

    const v2, 0x7f090399

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 2369
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 2370
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->tvSacleAniEnlarge()V

    .line 2372
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda2;-><init>(Lcom/android/camera/CaptureUI;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_e
    const-string p0, "tvRecording is null>>>>>>>>>>>>>> "

    .line 2375
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public showRefocusToast(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public showRelightCover(I)V
    .locals 2

    const v0, 0x3faaaaab

    .line 3587
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->getTopBarMargin(F)I

    move-result v0

    .line 3588
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mRelightCover:Landroid/widget/ImageView;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 3589
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRelightCover:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 3590
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRelightCover:Landroid/widget/ImageView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showSeekBarLayout(II)V
    .locals 2

    .line 5056
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v1, "pref_camera2_screen_capture_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "CAM_CaptureUI"

    const-string p1, "showSeekBarLayout, mFucosView is NULL return "

    .line 5057
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5060
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    if-nez v0, :cond_1

    .line 5061
    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->loadExposView()V

    .line 5063
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_2

    .line 5064
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5065
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_2
    const/16 v0, 0x32

    .line 5069
    sput v0, Lcom/android/camera/CaptureUI;->EXPOS_VALUE:I

    .line 5070
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 5071
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFucosView:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->requestLayout()V

    const/4 v0, 0x1

    .line 5072
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    const/4 v0, 0x0

    .line 5073
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/CaptureUI;->layoutSeekBarLocation(IIZ)V

    .line 5074
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->isFocusInDraging:Z

    return-void
.end method

.method public showSettingToast(Ljava/lang/String;)V
    .locals 4

    .line 5573
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_0

    .line 5574
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5575
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    .line 5577
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RotateTextToast showSettingToast mOrientation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5579
    new-instance v0, Lcom/android/camera/ui/RotateTextToast;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lcom/android/camera/ui/RotateTextToast;-><init>(Landroid/app/Activity;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    .line 5580
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 v0, 0x2

    const-string v1, "torch"

    const-string v2, "pref_camera2_flashmode_key"

    const-string v3, "on"

    if-ne p1, v0, :cond_2

    .line 5581
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 5582
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 5583
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p1}, Lcom/android/camera/ui/RotateTextToast;->useFilterTopMargin()V

    goto/16 :goto_0

    .line 5586
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getAutoHDRDetectResult()Z

    move-result p1

    if-nez p1, :cond_4

    .line 5587
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 5588
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5589
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x13

    if-ne p1, v0, :cond_3

    .line 5590
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_macro_flashmode_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 5591
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    const-string v1, "pref_camera2_video_flashmode_key"

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5592
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 5593
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x32

    if-eq p1, v0, :cond_5

    .line 5594
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p1}, Lcom/android/camera/ui/RotateTextToast;->useTopMargin()V

    .line 5597
    :cond_5
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->show()V

    return-void
.end method

.method public showSurfaceView()V
    .locals 1

    const-string p0, "CAM_CaptureUI"

    const-string v0, "showSurfaceView"

    .line 4264
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public showToastText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 5631
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    if-eqz v0, :cond_0

    .line 5632
    invoke-virtual {v0}, Lcom/android/camera/ui/ToastText;->cancel()V

    const/4 v0, 0x0

    .line 5633
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    .line 5635
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ToastText showToastText mOrientation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/CaptureUI;->mOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5636
    new-instance v0, Lcom/android/camera/ui/ToastText;

    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p1, p2}, Lcom/android/camera/ui/ToastText;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    .line 5637
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result p2

    if-ne p1, p2, :cond_1

    .line 5638
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    invoke-virtual {p1}, Lcom/android/camera/ui/ToastText;->useTopMargin()V

    .line 5640
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mToastText:Lcom/android/camera/ui/ToastText;

    invoke-virtual {p0}, Lcom/android/camera/ui/ToastText;->show()V

    return-void
.end method

.method public showUI()V
    .locals 1

    .line 3417
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 3419
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mUIhidden:Z

    .line 3420
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/PieRenderer;->setBlockFocus(Z)V

    return-void
.end method

.method public showUIAfterCountDown()V
    .locals 1

    const/4 v0, 0x0

    .line 3260
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V

    .line 3261
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {p0, v0}, Lcom/android/camera/PreviewGestures;->setZoomOnly(Z)V

    return-void
.end method

.method public showUIAfterTimelapsButtonsAnim()V
    .locals 1

    const/4 v0, 0x0

    .line 3265
    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V

    .line 3266
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mGestures:Lcom/android/camera/PreviewGestures;

    invoke-virtual {p0, v0}, Lcom/android/camera/PreviewGestures;->setZoomOnly(Z)V

    return-void
.end method

.method public showVisionDialog(Landroid/app/AlertDialog;IIIILandroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 5535
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5536
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    if-eqz p6, :cond_0

    .line 5538
    invoke-virtual {p1, p4, p6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_0
    if-eqz p7, :cond_1

    .line 5541
    invoke-virtual {p1, p5, p7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_1
    if-eqz p9, :cond_2

    .line 5544
    invoke-virtual {p1, p9}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 5546
    :cond_2
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    if-eqz p8, :cond_3

    .line 5548
    invoke-virtual {p0, p8}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_3
    return-void
.end method

.method public startCountDown(IZ)V
    .locals 2

    .line 3666
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    iget-boolean v0, v0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3671
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startCountDown playSound = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3672
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 3674
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->closeSettingPopupList()Z

    .line 3675
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->closeModePopupList()V

    .line 3676
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->initializeCountDown()V

    .line 3677
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/ui/CountDownView;->startCountDown(IZ)V

    .line 3678
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_quick_zoom_key"

    const-string v0, "off"

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3679
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "pref_camera2_ruler_view_key"

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 3680
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3681
    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 3682
    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 3683
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideUIWhileCountDown()V

    .line 3684
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOn()V

    :cond_2
    :goto_0
    return-void
.end method

.method public startSelfieFlash()V
    .locals 1

    .line 4235
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSelfieView:Lcom/android/camera/ui/SelfieFlashView;

    if-nez v0, :cond_0

    .line 4237
    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 4238
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSelfieView:Lcom/android/camera/ui/SelfieFlashView;

    invoke-virtual {v0}, Lcom/android/camera/ui/SelfieFlashView;->open()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 4239
    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->setScreenBrightness(F)F

    move-result v0

    iput v0, p0, Lcom/android/camera/CaptureUI;->mScreenBrightness:F

    return-void
.end method

.method public startSoundCountDown(ILjava/lang/String;)V
    .locals 1

    .line 3687
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->clearFocus()V

    .line 3688
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/android/camera/CaptureUI;->initializeCountDown()V

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x2

    :cond_1
    const-string v0, "on"

    .line 3691
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 3696
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mCountDownView:Lcom/android/camera/ui/CountDownView;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/CountDownView;->startCountDown(IZ)V

    return-void
.end method

.method public startTimeLapsButtonAnim(Z)V
    .locals 1

    .line 2595
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 2596
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/TimeLapsButtonView;->startAnim(Z)V

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 2598
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->hideCameraControls(Z)V

    :cond_1
    return-void
.end method

.method public startVideoBtnAnim()V
    .locals 2

    .line 2513
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v1, 0x7f0803c8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2514
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v1, 0x7f080514

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 2515
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2516
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->playFadeIn(Landroid/view/View;)V

    return-void
.end method

.method public stopSelfieFlash()V
    .locals 2

    .line 4243
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mSelfieView:Lcom/android/camera/ui/SelfieFlashView;

    if-nez v0, :cond_0

    .line 4246
    iget v0, p0, Lcom/android/camera/CaptureUI;->mScreenBrightness:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_0

    .line 4247
    invoke-direct {p0, v0}, Lcom/android/camera/CaptureUI;->setScreenBrightness(F)F

    :cond_0
    return-void
.end method

.method public stopTimeLapsButtonAnim()V
    .locals 2

    .line 2603
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mTimeLapsButtonView:Lcom/android/camera/ui/TimeLapsButtonView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2604
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 2605
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$44;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$44;-><init>(Lcom/android/camera/CaptureUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public stopVideoBtnAnim()V
    .locals 4

    const/4 v0, 0x1

    .line 2520
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mSwitchPicFlag:Z

    .line 2521
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->clearAnimation()V

    .line 2522
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v1, 0x7f080513

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 2524
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->playFadeOut(Landroid/view/View;)V

    .line 2526
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2527
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/CircleProgressBar;->setAnimProgress(I)V

    .line 2530
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda0;-><init>(Lcom/android/camera/CaptureUI;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/CameraActivity;->postDelayInMainThread(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 0

    .line 1302
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isFrontSoftLightSupported()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1303
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isFrontSoftFlashModeOn()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1304
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showFrontSoftLightView()V

    goto :goto_0

    .line 1307
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->dismissFrontSoftLight()V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 1310
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    return-void
.end method

.method public switchPic()V
    .locals 4

    .line 2483
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI;->mSwitchPicFlag:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2484
    iput-boolean v1, p0, Lcom/android/camera/CaptureUI;->mSwitchPicFlag:Z

    .line 2485
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v2, 0x7f0803c8

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2486
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v2, 0x7f080514

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 2487
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2488
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->playFadeIn(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 2492
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mSwitchPicFlag:Z

    .line 2493
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->clearAnimation()V

    .line 2494
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPlay:Landroid/widget/ImageButton;

    const v2, 0x7f080513

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 2496
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->playFadeOut(Landroid/view/View;)V

    .line 2498
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2499
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mCircleProgressBar:Lcom/android/camera/ui/CircleProgressBar;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/CircleProgressBar;->setAnimProgress(I)V

    .line 2502
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$$ExternalSyntheticLambda3;-><init>(Lcom/android/camera/CaptureUI;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/CameraActivity;->postDelayInMainThread(Ljava/lang/Runnable;J)V

    :goto_0
    return-void
.end method

.method public switchPlay()V
    .locals 2

    .line 2540
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isVideoPausing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2541
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mSwitchPlayFlag:Z

    .line 2542
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    const v1, 0x7f08031d

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2543
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onButtonContinue()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 2545
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->mSwitchPlayFlag:Z

    .line 2546
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mVideoBtnPause:Landroid/widget/ImageButton;

    const v1, 0x7f080322

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2547
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onButtonPause()V

    :goto_0
    return-void
.end method

.method public tvRotateAni0To90()V
    .locals 2

    .line 2251
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2252
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2253
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public tvRotateAni180To270()V
    .locals 2

    .line 2256
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2257
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2258
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public tvRotateAni270To180()V
    .locals 2

    .line 2262
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2263
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2264
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public tvRotateAni90To0()V
    .locals 2

    .line 2267
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotation"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    .line 2268
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2269
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x42b40000    # 90.0f
        0x0
    .end array-data
.end method

.method public tvSacleAniEnlarge()V
    .locals 8

    .line 2379
    new-instance v7, Landroid/view/animation/ScaleAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x42700000    # 60.0f

    const/high16 v6, 0x42700000    # 60.0f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    const/4 v0, 0x1

    .line 2380
    invoke-virtual {v7, v0}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    const-wide/16 v0, 0x12c

    .line 2382
    invoke-virtual {v7, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 2384
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    invoke-virtual {p0, v7}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public tvSacleAniNarrow()V
    .locals 8

    .line 2387
    new-instance v7, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x42c80000    # 100.0f

    const/high16 v6, 0x42c80000    # 100.0f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    const/4 v0, 0x1

    .line 2388
    invoke-virtual {v7, v0}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    const-wide/16 v0, 0xc8

    .line 2389
    invoke-virtual {v7, v0, v1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 2390
    iget-object p0, p0, Lcom/android/camera/CaptureUI;->tvRecording:Landroid/widget/TextView;

    invoke-virtual {p0, v7}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public unlockAFAE()V
    .locals 3

    .line 5198
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusLock:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5199
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFocusBox:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    const/high16 v1, 0x42b40000    # 90.0f

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/CaptureUI;->rotateAni(Landroid/view/View;FF)V

    .line 5200
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 5201
    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setNeedLockAFAE(Z)V

    .line 5202
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->applySettingsForLockAFAE(Z)V

    .line 5204
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_3

    .line 5205
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 5206
    iput-object v0, p0, Lcom/android/camera/CaptureUI;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_3
    return-void
.end method

.method public updateFaceViewCameraBound(Landroid/graphics/Rect;)V
    .locals 1

    .line 3934
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/FaceView;->setCameraBound(Landroid/graphics/Rect;)V

    .line 3935
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mFaceView:Lcom/android/camera/ui/FaceView;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/FaceView;->setZoom(F)V

    return-void
.end method

.method public updateTryViewLastImageState(Z)V
    .locals 2

    .line 5717
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateTryViewLastImageState =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5718
    iput-boolean p1, p0, Lcom/android/camera/CaptureUI;->mTryViewLastImage:Z

    return-void
.end method

.method public updateUseTextSize()V
    .locals 1

    const/4 v0, 0x1

    .line 4439
    iput-boolean v0, p0, Lcom/android/camera/CaptureUI;->useTextureSize:Z

    return-void
.end method

.method public updateZoomState(Ljava/lang/String;)V
    .locals 12

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateZoomState motoZoom ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "macro"

    const-string v2, "zoom"

    const-string v3, "wide"

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    const-string p1, "0.5"

    const v0, 0x7f080284

    const-string v5, "1"

    const v6, 0x7f080086

    const-string v7, "off"

    const-string v8, "pref_camera2_ruler_view_key"

    const-string v9, "pref_camera2_moto_zoom_state_key"

    const-string v10, "pref_camera2_id_key"

    const v11, 0x7f080081

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_1

    .line 982
    :pswitch_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v10, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 983
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v9, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 984
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v8, v7}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 985
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_3

    .line 986
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12026c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 987
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12026b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 988
    invoke-virtual {p0, v0, v1}, Lcom/android/camera/CaptureUI;->showToastText(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 990
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    const v1, 0x7f080283

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 991
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v0, v6}, Landroidx/appcompat/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 992
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 993
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz v0, :cond_3

    .line 994
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 995
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto/16 :goto_1

    .line 1017
    :pswitch_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v10, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1018
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v9, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1019
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v8, v7}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1020
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz v1, :cond_3

    .line 1021
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideToastText()V

    .line 1022
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string v2, "1x"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1023
    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    .line 1024
    iget-object v1, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 1025
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1026
    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {v0, v11}, Landroidx/appcompat/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 1027
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz v0, :cond_3

    .line 1028
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1029
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_1

    .line 1000
    :pswitch_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v10, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1001
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v9, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1002
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v8, v7}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1003
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz p1, :cond_3

    .line 1004
    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideToastText()V

    .line 1005
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1006
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    const-string v1, "0.5x"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x3f000000    # 0.5f

    .line 1007
    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->resetZoomRender(F)V

    .line 1008
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 1009
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mMacroView:Lcom/android/camera/ui/RotateImageView;

    invoke-virtual {p1, v11}, Landroidx/appcompat/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 1010
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mQuickZoomView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {p1, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1011
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mWideZoomView:Lcom/android/camera/ui/RotateTextView;

    if-eqz p1, :cond_3

    .line 1012
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1034
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mModule:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->changeTopControlBar(I)V

    :cond_4
    return-void

    :sswitch_data_0
    .sparse-switch
        0x37aed3 -> :sswitch_2
        0x3923d3 -> :sswitch_1
        0x62d9bcc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
