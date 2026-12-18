.class public Lcom/android/camera/UltraWideAngleVideoModuleProxy;
.super Lcom/android/camera/VideoModuleProxy;
.source "UltraWideAngleVideoModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_UltraWideAngleVideo"


# instance fields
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

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/VideoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 139
    invoke-super {p0, p1}, Lcom/android/camera/VideoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void
.end method

.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 145
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void
.end method

.method public getCameraID()I
    .locals 1

    const/4 v0, 0x3

    .line 74
    iput v0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getCloseButtonView()Landroid/widget/TextView;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    return-object p0
.end method

.method public getPauseButtonView()Lcom/android/camera/PauseButton;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    return-object p0
.end method

.method public getSnapshotButtonView()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    return-object p0
.end method

.method public init()V
    .locals 3

    .line 59
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->init()V

    .line 60
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object v0

    const v1, 0x7f0800c0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 61
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v0

    .line 64
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 66
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 67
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

    .line 66
    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 68
    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    :cond_0
    return-void
.end method

.method protected initPrivateUI()V
    .locals 4

    const-string v0, "CAM_UltraWideAngleVideo"

    const-string v1, "ultraWideAngleVideoModuleProxy initPrivateUI"

    .line 180
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    .line 182
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    .line 183
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 184
    iget-object v1, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v2, 0x7f0c00f0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 185
    iget-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903a9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/PauseButton;

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    .line 186
    invoke-virtual {v0, p0}, Lcom/android/camera/PauseButton;->setOnPauseButtonListener(Lcom/android/camera/PauseButton$OnPauseButtonListener;)V

    .line 187
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRecordingText()V

    .line 188
    iget-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f0903ac

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    .line 189
    new-instance v1, Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;-><init>(Lcom/android/camera/UltraWideAngleVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 198
    new-instance v0, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, v3}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 199
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 200
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    .line 208
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    .line 209
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0, v3}, Lcom/android/camera/ui/SpecialCameraPopup;->setVidePopUp(Z)V

    .line 210
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    const/16 v1, 0x26

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;->setCurrentModuleChecked(I)V

    .line 211
    invoke-virtual {p0}, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->showCloseButton()V

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 4

    .line 166
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 167
    new-instance v0, Lcom/android/camera/settings/flash/Flash;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/focus/Focus;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v3}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array {v0, v1, v2}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 173
    :goto_0
    iget-object v1, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 174
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 4

    .line 216
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_UltraWideAngleVideo"

    const-string v0, "setting icon is null"

    .line 217
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 220
    :goto_0
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 221
    aget-object v1, v1, v0

    const-string v2, "pref_camera2_savepath_key"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    .line 222
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    .line 224
    :cond_1
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v1, v1, v0

    const-string v3, "pref_camera2_video_arceis_key"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 225
    iget-object v1, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    aput v2, v1, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 228
    :cond_3
    iget-object v0, p0, Lcom/android/camera/VideoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 0

    .line 95
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onShutterButtonClick()V

    return-void
.end method

.method public onVideoRecordingStart()V
    .locals 0

    .line 105
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onVideoRecordingStart()V

    return-void
.end method

.method public onVideoRecordingStop()V
    .locals 0

    .line 114
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onVideoRecordingStop()V

    return-void
.end method

.method public showCloseButton()V
    .locals 4

    .line 233
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    .line 234
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 235
    iget-object v1, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    const v3, 0x7f0c00ee

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 237
    iget-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    .line 238
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12012a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object v0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy;->mCloseModuleTxt:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/UltraWideAngleVideoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/UltraWideAngleVideoModuleProxy$2;-><init>(Lcom/android/camera/UltraWideAngleVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
