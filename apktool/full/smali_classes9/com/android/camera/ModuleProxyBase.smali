.class public abstract Lcom/android/camera/ModuleProxyBase;
.super Ljava/lang/Object;
.source "ModuleProxyBase.java"

# interfaces
.implements Lcom/android/camera/IModuleProxy;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_ModuleProxyBase"


# instance fields
.field protected mActivity:Lcom/android/camera/CameraActivity;

.field protected mOrientation:I

.field public mPrivewChangByIso:Z


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    .line 29
    iput-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 30
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f050023

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    return-void
.end method


# virtual methods
.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 150
    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 151
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 152
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 153
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 154
    sget-object v1, Lcom/android/camera/CaptureModule;->frontBoken:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 155
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_SCENE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 156
    iget-boolean v1, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    if-ne v2, v1, :cond_1

    sget-object v1, Lcom/android/camera/CaptureModule;->streamType:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v1}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 157
    sget-object v1, Lcom/android/camera/CaptureModule;->streamType:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 159
    :cond_1
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 160
    sget-object v1, Lcom/android/camera/CaptureModule;->extendModeLongExp:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v1}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 161
    sget-object v1, Lcom/android/camera/CaptureModule;->extendModeLongExp:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 163
    :cond_2
    sget-object v1, Lcom/android/camera/CaptureModule;->extendModeScene:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v1}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 164
    sget-object v1, Lcom/android/camera/CaptureModule;->extendModeLongExp:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 168
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 170
    :cond_3
    :goto_0
    sget-object v1, Lcom/android/camera/CaptureModule;->backlightfacedetect:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v1}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/camera/ModuleProxyBase;->getCameraID()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 171
    sget-object p0, Lcom/android/camera/CaptureModule;->backlightfacedetect:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method public closeModePopupList()V
    .locals 0

    .line 0
    return-void
.end method

.method public closeSettingPopupList()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getCameraID()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getGLSurfaceThumbBitmap()Ljava/lang/Object;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getHightSpeedVideoRate()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "off"

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPreviewCallbackFormat()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSlideBeans()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSnapShotSize()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTimeLapsInterval()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public init()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/android/camera/ModuleProxyBase;->initSupportedSettings()V

    .line 39
    invoke-virtual {p0}, Lcom/android/camera/ModuleProxyBase;->initPrivateUI()V

    .line 40
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->reInitNavigation()V

    return-void
.end method

.method protected abstract initPrivateUI()V
.end method

.method protected abstract initSupportedSettings()V
.end method

.method public initVideoShutterButton()V
    .locals 0

    .line 0
    return-void
.end method

.method public isARrecording()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isModePopupShow()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isSDCardMounted(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public isSDCardUpdate()V
    .locals 0

    .line 0
    return-void
.end method

.method public isSettingItemShow(Ljava/lang/String;)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isSettingPopupShow()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAutoFocus()V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v0, :cond_1

    .line 191
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->takeFrontLightAutoPicture()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 194
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureStillPicture()V

    :cond_1
    return-void
.end method

.method public onBackPressed()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onCaptureUIFindViewEnd()V
    .locals 0

    .line 0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onCountDownFinished()V
    .locals 0

    .line 0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onNetworkAvailable()V
    .locals 0

    .line 0
    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 0

    .line 216
    iput p1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    return-void
.end method

.method public onShutterButtonFocus(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSingleTapUp(Landroid/view/View;II)V
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/android/camera/CaptureModule;->triggerFocusAtPoint(II)V

    return-void
.end method

.method public onVideoRecordingStart()V
    .locals 0

    .line 0
    return-void
.end method

.method public onVideoRecordingStop()V
    .locals 0

    .line 0
    return-void
.end method

.method public postInit()V
    .locals 0

    .line 0
    return-void
.end method

.method protected abstract removePrivateUI()V
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public unInit()V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/ModuleProxyBase;->unInitSupportedSettings()V

    .line 58
    invoke-virtual {p0}, Lcom/android/camera/ModuleProxyBase;->removePrivateUI()V

    return-void
.end method

.method protected unInitSupportedSettings()V
    .locals 1

    .line 62
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ISettings;

    .line 64
    invoke-interface {v0}, Lcom/android/camera/ISettings;->unInit()V

    goto :goto_0

    :cond_0
    return-void
.end method
