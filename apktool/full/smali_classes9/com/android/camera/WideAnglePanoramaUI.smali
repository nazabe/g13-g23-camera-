.class public Lcom/android/camera/WideAnglePanoramaUI;
.super Ljava/lang/Object;
.source "WideAnglePanoramaUI.java"


# static fields
.field public static final GUIDE_VIEW_DOWN:I = 0x1

.field public static final GUIDE_VIEW_LEFT:I = 0x2

.field public static final GUIDE_VIEW_RIGHT:I = 0x3

.field public static final GUIDE_VIEW_UP:I = 0x0

.field private static final SHAKE_LEVEL:I = 0x64

.field private static final SMALL_PREVIEW_FACTOR:I = 0x8

.field private static final TAG:Ljava/lang/String; = "WideAnglePanoramaUI"

.field private static final WARNING_FAR_TO_CENTER:I = 0x4

.field private static final WARNING_TOO_FAST:I = 0x2

.field private static final WARNING_TOO_SLOW:I = 0x3

.field private static final WARNING_VIEW_BOTTOM:I = 0x1

.field private static final WARNING_VIEW_LEFT:I = 0x2

.field private static final WARNING_VIEW_RIGHT:I = 0x3

.field private static final WARNING_VIEW_TOP:I = 0x0

.field private static mSmallPictureRatio:F = 2.2222223f

.field private static final mSmallPreviewHeightOffsetRatio:F = 0.0625f

.field private static restoreSpeedFastCount:I


# instance fields
.field private final LANDTIPTEXT_OTHER_SIDE_ROTATION:I

.field private final LANDTIPTEXT_ROTATION:I

.field private final PANO_CAPTURE_STOP:I

.field private final PANO_ORIENTATION_CHNGE:I

.field private final PORTTEXT_OTHER_SIDE_ROTATION:I

.field private final ROTATION_0:I

.field private final ROTATION_180:I

.field private final ROTATION_270:I

.field private final ROTATION_90:I

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isAccomplished:Z

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mCaptureLayout:Landroid/widget/RelativeLayout;

.field private mContenContainer:Landroid/widget/FrameLayout;

.field private mCurrPanoCaptureSts:Z

.field private mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

.field private final mHandler:Landroid/os/Handler;

.field private mLandScapseView:Z

.field private mLastModeIndx:I

.field private mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

.field private mOnpause:Z

.field private mOrientation:I

.field private mPanoTip:Landroid/widget/TextView;

.field private mPanoWarningBottom:Landroid/widget/TextView;

.field private mPanoWarningLeft:Landroid/widget/TextView;

.field private mPanoWarningRight:Landroid/widget/TextView;

.field private mPanoWarningTop:Landroid/widget/TextView;

.field private mPreviewFrame:Landroid/widget/FrameLayout;

.field private mPreviewImageView:Landroid/widget/ImageView;

.field private mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

.field private mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

.field private mRightToLeft:Z

.field private mSaveProgress:Landroid/widget/ProgressBar;

.field private mScreenHeight:I

.field private mScreenWidth:I

.field private mShakeX:I

.field private mShutterButton:Lcom/android/camera/ShutterButton;

.field private mSupportLand:Z

.field private mUIinit:Z

.field private mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 4

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x5a

    .line 57
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->LANDTIPTEXT_ROTATION:I

    const/16 v1, 0xb4

    .line 58
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaUI;->PORTTEXT_OTHER_SIDE_ROTATION:I

    const/16 v2, 0x10e

    .line 59
    iput v2, p0, Lcom/android/camera/WideAnglePanoramaUI;->LANDTIPTEXT_OTHER_SIDE_ROTATION:I

    const/4 v3, 0x0

    .line 66
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->ROTATION_0:I

    .line 67
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->ROTATION_90:I

    .line 68
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaUI;->ROTATION_180:I

    .line 69
    iput v2, p0, Lcom/android/camera/WideAnglePanoramaUI;->ROTATION_270:I

    .line 70
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOrientation:I

    .line 72
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->PANO_ORIENTATION_CHNGE:I

    const/4 v0, 0x1

    .line 73
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->PANO_CAPTURE_STOP:I

    .line 80
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLastModeIndx:I

    .line 81
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mShakeX:I

    .line 82
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mScreenWidth:I

    .line 83
    iput v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mScreenHeight:I

    .line 84
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSupportLand:Z

    .line 85
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOnpause:Z

    .line 86
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightToLeft:Z

    .line 87
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLandScapseView:Z

    .line 88
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUIinit:Z

    .line 89
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCurrPanoCaptureSts:Z

    .line 90
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->isAccomplished:Z

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->firstLines:Ljava/util/List;

    .line 114
    new-instance v0, Lcom/android/camera/WideAnglePanoramaUI$1;

    invoke-direct {v0, p0}, Lcom/android/camera/WideAnglePanoramaUI$1;-><init>(Lcom/android/camera/WideAnglePanoramaUI;)V

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mHandler:Landroid/os/Handler;

    .line 133
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 134
    iput-object p2, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/WideAnglePanoramaUI;)Landroid/widget/TextView;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoTip:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/WideAnglePanoramaUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method private checkRightToLeftByLanguage()V
    .locals 2

    .line 489
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    if-nez v0, :cond_0

    return-void

    .line 492
    :cond_0
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ar"

    .line 493
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "iw"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "fa"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 496
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightToLeft:Z

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 494
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightToLeft:Z

    :goto_1
    return-void
.end method

.method private hideSwitcher()V
    .locals 2

    .line 320
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/WideAnglePanoramaUI$4;

    invoke-direct {v1, p0}, Lcom/android/camera/WideAnglePanoramaUI$4;-><init>(Lcom/android/camera/WideAnglePanoramaUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initParameters()V
    .locals 3

    .line 294
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->getRealScreenWidth()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mScreenWidth:I

    .line 295
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->getRealScreenHeight()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mScreenHeight:I

    .line 296
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050079

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSupportLand:Z

    .line 298
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x78

    .line 300
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    .line 301
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    .line 302
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 303
    sput v1, Lcom/android/camera/WideAnglePanoramaUI;->mSmallPictureRatio:F

    goto :goto_0

    :cond_0
    const-string v0, "WideAnglePanoramaUI"

    const-string v1, "get previewSize is NULL"

    .line 305
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->checkRightToLeftByLanguage()V

    .line 310
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getLastModeIndex()I

    move-result v0

    iput v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLastModeIndx:I

    return-void
.end method

.method private orientationChanged(I)V
    .locals 0

    .line 0
    return-void
.end method

.method private printLog()V
    .locals 0

    .line 0
    return-void
.end method

.method private setAllGuideViewInvisible()V
    .locals 2

    const-string v0, "WideAnglePanoramaUI"

    const-string v1, "setAllGuideViewInvisible"

    .line 622
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 624
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 625
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 626
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setContentView()V
    .locals 7

    const-string v0, "setContentView +"

    const-string v1, "WideAnglePanoramaUI"

    .line 238
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    .line 240
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v2, "layout_inflater"

    .line 241
    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 242
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v3, 0x7f0c00bc

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 244
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f090280

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCaptureLayout:Landroid/widget/RelativeLayout;

    .line 245
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f0901af

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/widget/LeftGuideView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    .line 246
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f0902c2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/widget/RightGuideView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    .line 247
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f0903a5

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/widget/UpGuideView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    .line 248
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09010f

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/widget/DownGuideView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    .line 249
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09000f

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSaveProgress:Landroid/widget/ProgressBar;

    .line 250
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f090006

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPreviewFrame:Landroid/widget/FrameLayout;

    .line 251
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f090007

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPreviewImageView:Landroid/widget/ImageView;

    .line 252
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09027b

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoTip:Landroid/widget/TextView;

    .line 253
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09027f

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningTop:Landroid/widget/TextView;

    .line 254
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09027c

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningBottom:Landroid/widget/TextView;

    .line 255
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09027e

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    .line 256
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const v2, 0x7f09027d

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    .line 258
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->firstLines:Ljava/util/List;

    const/16 v2, 0x32

    .line 260
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 261
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 263
    :cond_1
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 264
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->initNewUI()V

    goto :goto_0

    .line 266
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/android/camera/WideAnglePanoramaUI$3;

    invoke-direct {v2, p0}, Lcom/android/camera/WideAnglePanoramaUI$3;-><init>(Lcom/android/camera/WideAnglePanoramaUI;)V

    const-wide/16 v5, 0x3e8

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 276
    :goto_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v4}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 277
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v2, 0x7f09030a

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ShutterButton;

    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-eqz v0, :cond_3

    const/4 v2, 0x0

    .line 278
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 279
    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setContentViewVisble()V

    const-string p0, "setContentView -"

    .line 280
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setShutterButtonRecoding(Z)V
    .locals 0

    .line 478
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mShutterButton:Lcom/android/camera/ShutterButton;

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const p1, 0x7f0800bd

    .line 482
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    const p1, 0x7f0800a5

    .line 484
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method private showSwitcher()V
    .locals 2

    .line 330
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/WideAnglePanoramaUI$5;

    invoke-direct {v1, p0}, Lcom/android/camera/WideAnglePanoramaUI$5;-><init>(Lcom/android/camera/WideAnglePanoramaUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showWarningViewbyTip(I)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 470
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_4

    .line 471
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 466
    :cond_1
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_4

    .line 467
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 462
    :cond_2
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningBottom:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_4

    .line 463
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningBottom:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 458
    :cond_3
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningTop:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_4

    .line 459
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningTop:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public checkThumbnailLandLayout()Z
    .locals 0

    .line 204
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLandScapseView:Z

    return p0
.end method

.method public drawWarningText(II)V
    .locals 6

    if-eqz p1, :cond_0

    .line 385
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->hideAllWarningView()V

    return-void

    .line 388
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v1, 0x4

    if-eq p2, v1, :cond_2

    return-void

    :cond_2
    const p2, 0x7f1202e7

    goto :goto_0

    :cond_3
    const p2, 0x7f1202e8

    .line 403
    :goto_0
    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getCurrentGuideViewDirection()I

    move-result p1

    .line 404
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isPortraitScreen()Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    if-eqz p1, :cond_5

    if-eq p1, v3, :cond_5

    if-eq p1, v0, :cond_4

    if-eq p1, v2, :cond_5

    goto/16 :goto_3

    .line 413
    :cond_4
    invoke-direct {p0, v3}, Lcom/android/camera/WideAnglePanoramaUI;->showWarningViewbyTip(I)V

    .line 414
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningBottom:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    :cond_5
    const/4 p1, 0x0

    .line 409
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->showWarningViewbyTip(I)V

    .line 410
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningTop:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    :cond_6
    const/high16 v1, 0x43870000    # 270.0f

    const/high16 v4, 0x42b40000    # 90.0f

    const/16 v5, 0xb4

    if-eqz p1, :cond_a

    if-eq p1, v3, :cond_a

    if-eq p1, v0, :cond_7

    if-eq p1, v2, :cond_a

    goto :goto_3

    .line 433
    :cond_7
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->showWarningViewbyTip(I)V

    .line 434
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getDeviceRotation()I

    move-result p1

    if-nez p1, :cond_8

    .line 435
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setRotation(F)V

    goto :goto_1

    .line 436
    :cond_8
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getDeviceRotation()I

    move-result p1

    if-ne p1, v5, :cond_9

    .line 437
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 439
    :cond_9
    :goto_1
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 424
    :cond_a
    invoke-direct {p0, v2}, Lcom/android/camera/WideAnglePanoramaUI;->showWarningViewbyTip(I)V

    .line 425
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getDeviceRotation()I

    move-result p1

    if-nez p1, :cond_b

    .line 426
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setRotation(F)V

    goto :goto_2

    .line 427
    :cond_b
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mProxy:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->getDeviceRotation()I

    move-result p1

    if-ne p1, v5, :cond_c

    .line 428
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 430
    :cond_c
    :goto_2
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    :goto_3
    return-void
.end method

.method public getAnimationStatus()Z
    .locals 0

    .line 230
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->isAccomplished:Z

    return p0
.end method

.method public getBgHeight(I)I
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-ne v0, p1, :cond_1

    .line 631
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/widget/RightGuideView;->getBgHeight()I

    move-result v1

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x2

    if-ne v0, p1, :cond_2

    .line 633
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/ui/widget/LeftGuideView;->getBgHeight()I

    move-result v1

    :cond_2
    return v1
.end method

.method public getBgWidth(I)I
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 641
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/ui/widget/UpGuideView;->getBgWidth()I

    move-result v0

    :cond_0
    return v0

    :cond_1
    const/4 v1, 0x1

    if-ne v1, p1, :cond_2

    .line 643
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/ui/widget/DownGuideView;->getBgWidth()I

    move-result v0

    :cond_2
    return v0
.end method

.method public getPanoCaptureSts()Z
    .locals 0

    .line 175
    iget-boolean p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCurrPanoCaptureSts:Z

    return p0
.end method

.method public getPreviewFramLayout()Landroid/widget/FrameLayout;
    .locals 0

    .line 684
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPreviewFrame:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getUvDirection()I
    .locals 0

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public hideAllWarningView()V
    .locals 2

    .line 449
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningTop:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 450
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningBottom:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 451
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningRight:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 452
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoWarningLeft:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public init()V
    .locals 3

    const-string v0, "Init +"

    const-string v1, "WideAnglePanoramaUI"

    .line 138
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->initParameters()V

    .line 140
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setContentView()V

    const/4 v0, 0x0

    .line 141
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->setShutterButtonRecoding(Z)V

    const/4 v2, 0x1

    .line 142
    iput-boolean v2, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUIinit:Z

    .line 143
    iget-boolean v2, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSupportLand:Z

    if-eqz v2, :cond_0

    .line 144
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOrientation:I

    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->orientationChanged(I)V

    goto :goto_0

    .line 147
    :cond_0
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->orientationChanged(I)V

    .line 150
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->printLog()V

    const-string p0, "Init -"

    .line 151
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 285
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 286
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 287
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 288
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 289
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 290
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method public isEngineRunning()Z
    .locals 1

    .line 669
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSaveProgress:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 670
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    move v0, p0

    :cond_0
    return v0
.end method

.method public onOrientationChanged(I)V
    .locals 2

    .line 155
    iput p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOrientation:I

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onOrientationChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WideAnglePanoramaUI"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mSupportLand:Z

    if-eqz p1, :cond_0

    .line 158
    iget p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOrientation:I

    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaUI;->orientationChanged(I)V

    :cond_0
    return-void
.end method

.method public onPanoThumbScroll()V
    .locals 1

    .line 214
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCurrPanoCaptureSts:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 217
    invoke-virtual {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->setWarningText(I)V

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "onPause + "

    const-string v1, "WideAnglePanoramaUI"

    .line 163
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOnpause:Z

    const-string p0, "onPause - "

    .line 165
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "onResume + "

    const-string v1, "WideAnglePanoramaUI"

    .line 169
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOnpause:Z

    const-string p0, "onResume - "

    .line 171
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStartCapture()V
    .locals 1

    .line 183
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->hideSwitcher()V

    const/4 v0, 0x1

    .line 184
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->setShutterButtonRecoding(Z)V

    .line 185
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->hideAllWarningView()V

    return-void
.end method

.method public onStopCapture()V
    .locals 2

    .line 189
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->showSwitcher()V

    .line 190
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->hideAllWarningView()V

    .line 191
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCurrPanoCaptureSts:Z

    if-nez v0, :cond_0

    .line 192
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mOrientation:I

    invoke-virtual {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->onOrientationChanged(I)V

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/WideAnglePanoramaUI$2;

    invoke-direct {v1, p0}, Lcom/android/camera/WideAnglePanoramaUI$2;-><init>(Lcom/android/camera/WideAnglePanoramaUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 200
    invoke-direct {p0, v0}, Lcom/android/camera/WideAnglePanoramaUI;->setShutterButtonRecoding(Z)V

    return-void
.end method

.method public resetGuideView(I)V
    .locals 1

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 563
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "resetGuideView:unkonwn guide view type = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WideAnglePanoramaUI"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 543
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    if-nez p1, :cond_1

    return-void

    .line 544
    :cond_1
    invoke-virtual {p1}, Lcom/android/camera/ui/widget/RightGuideView;->reset()V

    .line 545
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 548
    :cond_2
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    if-nez p1, :cond_3

    return-void

    .line 549
    :cond_3
    invoke-virtual {p1}, Lcom/android/camera/ui/widget/LeftGuideView;->reset()V

    .line 550
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 558
    :cond_4
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    if-nez p1, :cond_5

    return-void

    .line 559
    :cond_5
    invoke-virtual {p1}, Lcom/android/camera/ui/widget/DownGuideView;->reset()V

    .line 560
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 553
    :cond_6
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    if-nez p1, :cond_7

    return-void

    .line 554
    :cond_7
    invoke-virtual {p1}, Lcom/android/camera/ui/widget/UpGuideView;->reset()V

    .line 555
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setContentViewVisble()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 222
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "WideAnglePanoramaUI"

    const-string v1, "set private container visble"

    .line 223
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mContenContainer:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setGuideViewVisiable(IZ)V
    .locals 2

    if-eqz p2, :cond_0

    .line 569
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPanoTip:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_a

    const/4 v1, 0x1

    if-eq p1, v1, :cond_7

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    .line 616
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setGuideViewVisiable:unkonwn guide view type = "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WideAnglePanoramaUI"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 572
    :cond_1
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    if-nez p1, :cond_2

    return-void

    .line 573
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setAllGuideViewInvisible()V

    if-eqz p2, :cond_3

    .line 575
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 580
    :cond_3
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 583
    :cond_4
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    if-nez p1, :cond_5

    return-void

    .line 584
    :cond_5
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setAllGuideViewInvisible()V

    if-eqz p2, :cond_6

    .line 586
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 591
    :cond_6
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 605
    :cond_7
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    if-nez p1, :cond_8

    return-void

    .line 606
    :cond_8
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setAllGuideViewInvisible()V

    if-eqz p2, :cond_9

    .line 608
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 613
    :cond_9
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 594
    :cond_a
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    if-nez p1, :cond_b

    return-void

    .line 595
    :cond_b
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaUI;->setAllGuideViewInvisible()V

    if-eqz p2, :cond_c

    .line 597
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 602
    :cond_c
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method

.method public setPanoCaptureSts(Z)V
    .locals 0

    .line 179
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mCurrPanoCaptureSts:Z

    return-void
.end method

.method public setPreviewBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 680
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPreviewImageView:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public setPreviewDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 676
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mPreviewImageView:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setWarningText(I)V
    .locals 0

    .line 0
    return-void
.end method

.method public startMiniPreviewAnimation(FFFF)V
    .locals 13

    .line 652
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 653
    new-instance v1, Landroid/view/animation/AlphaAnimation;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 655
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v5, 0x2

    const/4 v7, 0x2

    const/4 v9, 0x2

    const/4 v11, 0x2

    move-object v4, v2

    move v6, p1

    move v8, p2

    move/from16 v10, p3

    move/from16 v12, p4

    invoke-direct/range {v4 .. v12}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    const-wide/16 v3, 0x190

    .line 660
    invoke-virtual {v0, v3, v4}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    .line 661
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 662
    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 663
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public updateGuideView(ILjava/lang/Object;I)V
    .locals 1

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 535
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "updateGuideView:unkonwn guide view type = "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WideAnglePanoramaUI"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 511
    :cond_0
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    if-nez p1, :cond_1

    return-void

    .line 512
    :cond_1
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/RightGuideView;->moveLeft(F)V

    .line 513
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    int-to-float p2, p3

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/RightGuideView;->setBaseY(F)V

    .line 514
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mRightGuideView:Lcom/android/camera/ui/widget/RightGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 517
    :cond_2
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    if-nez p1, :cond_3

    return-void

    .line 518
    :cond_3
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/LeftGuideView;->moveRight(F)V

    .line 519
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    int-to-float p2, p3

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/LeftGuideView;->setBaseY(F)V

    .line 520
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mLeftGuideView:Lcom/android/camera/ui/widget/LeftGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 529
    :cond_4
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    if-nez p1, :cond_5

    return-void

    .line 530
    :cond_5
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/DownGuideView;->moveDown(F)V

    .line 531
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    int-to-float p2, p3

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/DownGuideView;->setBaseX(F)V

    .line 532
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mDownGuideView:Lcom/android/camera/ui/widget/DownGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 523
    :cond_6
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    if-nez p1, :cond_7

    return-void

    .line 524
    :cond_7
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/UpGuideView;->moveUp(F)V

    .line 525
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    int-to-float p2, p3

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/widget/UpGuideView;->setBaseX(F)V

    .line 526
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI;->mUpGuideView:Lcom/android/camera/ui/widget/UpGuideView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void
.end method
