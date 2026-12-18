.class public Lcom/android/camera/IntentPhotoModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "IntentPhotoModuleProxy.java"


# static fields
.field private static final FAST_RUN_BEAUTY:Ljava/lang/String; = "android.camera.action.SHORTCUT_SELFIE"

.field private static final TAG:Ljava/lang/String; = "CAM_IntentPhoto"


# instance fields
.field private mGetIdFromIntent:Z


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, Lcom/android/camera/IntentPhotoModuleProxy;->mGetIdFromIntent:Z

    return-void
.end method

.method private isFrontFacing()Z
    .locals 4

    .line 95
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    const/4 v1, 0x1

    .line 97
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 99
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0

    :catch_0
    move-exception p0

    .line 103
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    return v1
.end method

.method private isSelfieCaptureIntent()Z
    .locals 1

    .line 114
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.camera.action.SHORTCUT_SELFIE"

    .line 115
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected initPrivateUI()V
    .locals 5

    const-string v0, "CAM_IntentPhoto"

    const-string v1, "initPrivateUI"

    .line 38
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 41
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/android/camera/CameraActivity;->setThumbnailImageVisible(Z)V

    .line 42
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v3}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 43
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 44
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v4, Lcom/android/camera/IntentPhotoModuleProxy$1;

    invoke-direct {v4, p0}, Lcom/android/camera/IntentPhotoModuleProxy$1;-><init>(Lcom/android/camera/IntentPhotoModuleProxy;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v4, v3}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 63
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v1, Lcom/android/camera/ui/TimeSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v4}, Lcom/android/camera/ui/TimeSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    .line 66
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance v1, Lcom/android/camera/ui/RatioSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v4, v3}, Lcom/android/camera/ui/RatioSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    .line 69
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ne v2, v1, :cond_0

    .line 73
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    goto :goto_0

    .line 75
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 76
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 77
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 78
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->hideFlash()V

    .line 80
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/IntentPhotoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/IntentPhotoModuleProxy$2;-><init>(Lcom/android/camera/IntentPhotoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 0

    .line 0
    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchCamera cameraIdToSwitch = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_IntentPhoto"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_id_key"

    invoke-virtual {v1, v2, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 131
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 132
    invoke-virtual {p0}, Lcom/android/camera/IntentPhotoModuleProxy;->unInit()V

    .line 133
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    .line 134
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    return-void
.end method

.method public unInit()V
    .locals 0

    .line 121
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    return-void
.end method
