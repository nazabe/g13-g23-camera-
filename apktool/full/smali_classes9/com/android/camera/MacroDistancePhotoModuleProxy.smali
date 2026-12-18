.class public Lcom/android/camera/MacroDistancePhotoModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "MacroDistancePhotoModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_MacroDistancePhotoModuleProxy"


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

.field private flashIcon:Lcom/android/camera/ui/FlashSwitcher;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mUI:Lcom/android/camera/MacroDistancePhotoUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->firstLines:Ljava/util/List;

    .line 46
    iput-object p1, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method private applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V
    .locals 1

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyFlash: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_MacroDistancePhotoModuleProxy"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p0, "on"

    .line 146
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-nez p0, :cond_2

    const-string p0, "off"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 152
    :cond_1
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 153
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 148
    :cond_2
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 149
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private setPreviewGesterEnable(Z)V
    .locals 0

    .line 137
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    .line 139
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
    .locals 5

    const-string v0, "applySettingsToCameraDevice +"

    const-string v1, "CAM_MacroDistancePhotoModuleProxy"

    .line 123
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    if-eqz v0, :cond_1

    .line 128
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 129
    invoke-interface {v4, p1}, Lcom/android/camera/ISettings;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 132
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_macro_flashmode_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-direct {p0, p1, v0}, Lcom/android/camera/MacroDistancePhotoModuleProxy;->applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V

    const-string p0, "applySettingsToCameraDevice -"

    .line 134
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getCameraID()I
    .locals 1

    .line 118
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getConfigMacroDistanceCameraId()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    return v0
.end method

.method public init()V
    .locals 1

    .line 51
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, v0}, Lcom/android/camera/MacroDistancePhotoModuleProxy;->setPreviewGesterEnable(Z)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 7

    const-string v0, "CAM_MacroDistancePhotoModuleProxy"

    const-string v1, "initPrivateUI"

    .line 57
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1208ec

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    iget-object v1, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 61
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v2, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 62
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v3

    .line 65
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 66
    iget-object v2, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    int-to-float v5, v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual {v2, v4, v5}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 69
    :cond_0
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 2

    const-string v0, "CAM_MacroDistancePhotoModuleProxy"

    const-string v1, "initSupportedSettings"

    .line 79
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 89
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 90
    new-instance v0, Lcom/android/camera/MacroDistancePhotoUI;

    iget-object v1, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p0}, Lcom/android/camera/MacroDistancePhotoUI;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/MacroDistancePhotoModuleProxy;)V

    iput-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mUI:Lcom/android/camera/MacroDistancePhotoUI;

    .line 92
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->firstLines:Ljava/util/List;

    const/16 v1, 0x13

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 95
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 97
    :cond_1
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mUI:Lcom/android/camera/MacroDistancePhotoUI;

    invoke-virtual {p0}, Lcom/android/camera/MacroDistancePhotoUI;->initUI()V

    :goto_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 0

    .line 113
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onShutterButtonClick()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 1

    .line 74
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public unInit()V
    .locals 1

    .line 102
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    const/4 v0, 0x1

    .line 103
    invoke-direct {p0, v0}, Lcom/android/camera/MacroDistancePhotoModuleProxy;->setPreviewGesterEnable(Z)V

    .line 104
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method
