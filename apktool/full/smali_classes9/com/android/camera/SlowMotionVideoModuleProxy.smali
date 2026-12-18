.class public Lcom/android/camera/SlowMotionVideoModuleProxy;
.super Lcom/android/camera/VideoModuleProxy;
.source "SlowMotionVideoModuleProxy.java"


# static fields
.field private static final HFR_DEFAULT_SIZE_1080:Ljava/lang/String; = "1920x1080"

.field private static final HFR_DEFAULT_SIZE_720:Ljava/lang/String; = "1280x720"

.field private static final HFR_ROW_NUM:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_SlowMotionVideo"


# instance fields
.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mCloseModuleTxt:Landroid/widget/TextView;

.field private mParent:Landroid/widget/FrameLayout;

.field private mPauseButton:Lcom/android/camera/PauseButton;

.field private mRecordingTimeRect:Lcom/android/camera/ui/RotateLayout;

.field private mRecordingTimeView:Landroid/widget/TextView;

.field private mSupportedSettings:[Lcom/android/camera/ISettings;

.field private mVideoRootView:Landroid/widget/FrameLayout;

.field private mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/android/camera/VideoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 53
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->firstLines:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/SlowMotionVideoModuleProxy;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->firstLines:Ljava/util/List;

    return-object p0
.end method

.method private applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V
    .locals 1

    .line 242
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyFlash: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_SlowMotionVideo"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p0, "on"

    .line 244
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-nez p0, :cond_2

    const-string p0, "off"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 250
    :cond_1
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 251
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 246
    :cond_2
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 247
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private applyWideAngle(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 258
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->isSupportedWideAngleSetting(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 259
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-nez p0, :cond_2

    .line 260
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportWideAngleModule()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_wide_angle_state_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :try_start_0
    const-string v0, "on"

    .line 264
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 265
    sget-object p0, Lcom/android/camera/CaptureModule;->fishEyeRectifyEnable2:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 267
    :cond_1
    sget-object p0, Lcom/android/camera/CaptureModule;->fishEyeRectifyEnable2:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 269
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private getCameraLogicalId()I
    .locals 2

    .line 161
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->getCameraID()I

    move-result v0

    if-nez v0, :cond_1

    .line 162
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainIdZoom()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 165
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getMainIdZoom()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 168
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->getCameraID()I

    move-result p0

    :goto_0
    return p0
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 0
    return-void
.end method

.method public getCameraID()I
    .locals 1

    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getCloseButtonView()Landroid/widget/TextView;
    .locals 0

    .line 227
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    return-object p0
.end method

.method public getHightSpeedVideoRate()Ljava/lang/String;
    .locals 1

    .line 142
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_video_quality_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValueIndex(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-string p0, "120"

    return-object p0

    .line 145
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_hfr_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPauseButtonView()Lcom/android/camera/PauseButton;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1280x720"

    return-object p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1280x720"

    return-object p0
.end method

.method public getSlideBeans()Ljava/util/ArrayList;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 431
    :cond_0
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_1

    .line 432
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12071e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 433
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 435
    :cond_1
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    if-eqz v0, :cond_3

    .line 436
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120564

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/MicSwitcher;->getNeedCameraId()Z

    move-result v8

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v1

    const/4 v10, 0x1

    xor-int/lit8 v9, v1, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZZ)V

    .line 437
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getIsHesdsetPlugged()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, v10}, Lcom/android/camera/ui/SlideBean;->setHideIndex(I)V

    .line 438
    :cond_2
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    :cond_3
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSlideBeans()Ljava/util/List;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->getSlideBeans()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 223
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public init()V
    .locals 3

    .line 75
    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->initVideoShutterButton()V

    .line 76
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->init()V

    .line 77
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->filterHFROptions()V

    .line 78
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 79
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 80
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 81
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 83
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    .line 85
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 86
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 87
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getCamera2Mode()Z

    move-result v1

    invoke-static {p0, v1}, Lcom/android/camera/CameraHolder;->setCamera2Mode(Landroid/content/Context;Z)V

    .line 88
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_id_key"

    .line 88
    invoke-virtual {p0, v2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 90
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    :cond_0
    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 347
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 348
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 349
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 350
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 351
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 352
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 6

    const-string v0, "CAM_SlowMotionVideo"

    const-string v1, "slowMotionVideoModuleProxy initPrivateUI"

    .line 290
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    .line 292
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    .line 293
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 294
    iget-object v1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v2, 0x7f0c00f0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 295
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903a9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/PauseButton;

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    .line 296
    invoke-virtual {v0, p0}, Lcom/android/camera/PauseButton;->setOnPauseButtonListener(Lcom/android/camera/PauseButton$OnPauseButtonListener;)V

    .line 297
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRecordingText()V

    .line 298
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903ac

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    .line 299
    new-instance v1, Lcom/android/camera/SlowMotionVideoModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/SlowMotionVideoModuleProxy$3;-><init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 309
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 310
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    iget v2, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 312
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 314
    :cond_0
    new-instance v1, Lcom/android/camera/ui/MicSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/ui/MicSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/VideoModuleProxy;->micIcon:Lcom/android/camera/ui/MicSwitcher;

    .line 315
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 318
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 319
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/SpecialCameraPopup;->setVidePopUp(Z)V

    .line 320
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;->setCurrentModuleChecked(I)V

    .line 321
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 322
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->firstLines:Ljava/util/List;

    .line 323
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 324
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 328
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 329
    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->initNewUI()V

    goto :goto_0

    .line 331
    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/android/camera/SlowMotionVideoModuleProxy$4;

    invoke-direct {v1, p0}, Lcom/android/camera/SlowMotionVideoModuleProxy$4;-><init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V

    const-wide/16 v4, 0x7d0

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 341
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 342
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 5

    .line 275
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 276
    new-instance v0, Lcom/android/camera/settings/flash/Flash;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/focus/Focus;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v3}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/wideangle/WideAngle;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v4}, Lcom/android/camera/settings/wideangle/WideAngle;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 283
    :goto_0
    iget-object v1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 284
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public initVideoShutterButton()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoBtnPlayVisible(Z)V

    .line 97
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 4

    .line 362
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_SlowMotionVideo"

    const-string v0, "setting icon is null"

    .line 363
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 366
    :goto_0
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_6

    .line 367
    aget-object v1, v1, v0

    const-string v2, "pref_camera2_video_quality_key"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05007b

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 368
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 370
    :cond_1
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 371
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 373
    :cond_2
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_hfr_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 374
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    const/4 v3, 0x1

    aput v3, v1, v0

    .line 376
    :cond_3
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_video_arceis_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 377
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 379
    :cond_4
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_selfiemirror_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 380
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 383
    :cond_6
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 4

    .line 408
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 409
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 412
    :goto_0
    iget-object v3, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v3}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 413
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    move v0, v1

    .line 416
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 417
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->stopRecordingVideoAndSwitchPic()V

    .line 418
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    return v1
.end method

.method public onPause()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 1

    .line 154
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onShutterButtonClick()V

    .line 155
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public onVideoRecordingStart()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 190
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    invoke-virtual {p0, v1}, Lcom/android/camera/PauseButton;->setPaused(Z)V

    return-void
.end method

.method public onVideoRecordingStop()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/SlowMotionVideoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/SlowMotionVideoModuleProxy$2;-><init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 1

    .line 357
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public showCloseButton()V
    .locals 4

    .line 388
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    .line 389
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 390
    iget-object v1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    const v3, 0x7f0c00e2

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 391
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 392
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    .line 393
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12012c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/SlowMotionVideoModuleProxy$5;

    invoke-direct {v1, p0}, Lcom/android/camera/SlowMotionVideoModuleProxy$5;-><init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->closeSettingPopupList()Z

    .line 128
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    .line 130
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    .line 132
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 133
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/16 p1, 0x1e

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 107
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->unInit()V

    .line 108
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/SlowMotionVideoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/SlowMotionVideoModuleProxy$1;-><init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public uninitVideoShutterButton()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoBtnPlayVisible(Z)V

    .line 102
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method
