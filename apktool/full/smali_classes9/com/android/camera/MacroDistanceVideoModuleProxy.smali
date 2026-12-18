.class public Lcom/android/camera/MacroDistanceVideoModuleProxy;
.super Lcom/android/camera/VideoModuleProxy;
.source "MacroDistanceVideoModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_MacroDistanceVideoModuleProxy"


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

.field private mFlashOverlay:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/camera/VideoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->firstLines:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/MacroDistanceVideoModuleProxy;)Landroid/view/View;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->mFlashOverlay:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/MacroDistanceVideoModuleProxy;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->firstLines:Ljava/util/List;

    return-object p0
.end method

.method private applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V
    .locals 1

    .line 73
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyFlash: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "CAM_MacroDistanceVideoModuleProxy"

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 75
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private setPreviewGesterEnable(Z)V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Lcom/android/camera/VideoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, v0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V

    return-void
.end method

.method public getCameraID()I
    .locals 1

    .line 80
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getConfigMacroDistanceVideoCameraId()I

    move-result v0

    iput v0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getCloseButtonView()Landroid/widget/TextView;
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    return-object p0
.end method

.method public getPauseButtonView()Lcom/android/camera/PauseButton;
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 3

    .line 213
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_video_quality_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1920x1080"

    .line 218
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 220
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->getCameraID()I

    move-result p0

    const-string v1, "1280x720"

    invoke-virtual {v0, v2, v1, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    move-object v0, v1

    .line 222
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPictureSize  pictureSize = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "CAM_MacroDistanceVideoModuleProxy"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public init()V
    .locals 2

    const-string v0, "CAM_MacroDistanceVideoModuleProxy"

    const-string v1, "initAutoVideoModuleUI"

    .line 51
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object v0

    const v1, 0x7f0800c0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 53
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->init()V

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, v0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->setPreviewGesterEnable(Z)V

    .line 55
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    .line 97
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 98
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v2, 0x7f0c00f0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 99
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903a9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/PauseButton;

    iput-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    .line 100
    invoke-virtual {v0, p0}, Lcom/android/camera/PauseButton;->setOnPauseButtonListener(Lcom/android/camera/PauseButton$OnPauseButtonListener;)V

    .line 101
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRecordingText()V

    .line 103
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903ac

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    .line 104
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f090154

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->mFlashOverlay:Landroid/view/View;

    .line 105
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    new-instance v1, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy$1;-><init>(Lcom/android/camera/MacroDistanceVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 120
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    .line 124
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 125
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/SpecialCameraPopup;->setVidePopUp(Z)V

    .line 126
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    const/16 v1, 0x25

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;->setCurrentModuleChecked(I)V

    .line 129
    iget-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->firstLines:Ljava/util/List;

    .line 131
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 132
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 135
    invoke-virtual {p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->showCloseButton()V

    .line 137
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 4

    .line 228
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_MacroDistanceVideoModuleProxy"

    const-string v0, "setting icon is null"

    .line 229
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 232
    :goto_0
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_5

    .line 233
    aget-object v1, v1, v0

    const-string v2, "pref_camera2_video_quality_key"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    .line 234
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 236
    :cond_1
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 237
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 239
    :cond_2
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_video_arceis_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 240
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 242
    :cond_3
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_selfiemirror_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 243
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 246
    :cond_5
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 4

    .line 251
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 252
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 255
    :goto_0
    iget-object v3, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v3}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 256
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {v0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    move v0, v1

    .line 259
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 260
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->stopRecordingVideoAndSwitchPic()V

    .line 261
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    return v1
.end method

.method public onPause()V
    .locals 1

    .line 268
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 1

    .line 147
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onShutterButtonClick()V

    .line 148
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public onVideoRecordingStart()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 155
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    invoke-virtual {p0, v1}, Lcom/android/camera/PauseButton;->setPaused(Z)V

    return-void
.end method

.method public onVideoRecordingStop()V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/MacroDistanceVideoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy$2;-><init>(Lcom/android/camera/MacroDistanceVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 1

    .line 142
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public showCloseButton()V
    .locals 3

    .line 186
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 187
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0c007c

    .line 186
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900c0

    .line 188
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    .line 189
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f120124

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/MacroDistanceVideoModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/MacroDistanceVideoModuleProxy$3;-><init>(Lcom/android/camera/MacroDistanceVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 3

    .line 202
    invoke-virtual {p0}, Lcom/android/camera/VideoModuleProxy;->closeSettingPopupList()Z

    .line 203
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 205
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_id_key"

    invoke-virtual {v1, v2, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 207
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    .line 208
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 60
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->unInit()V

    const/4 v0, 0x1

    .line 61
    invoke-direct {p0, v0}, Lcom/android/camera/MacroDistanceVideoModuleProxy;->setPreviewGesterEnable(Z)V

    .line 62
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 63
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method
