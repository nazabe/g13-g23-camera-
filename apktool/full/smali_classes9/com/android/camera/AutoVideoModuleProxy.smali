.class public Lcom/android/camera/AutoVideoModuleProxy;
.super Lcom/android/camera/VideoModuleProxy;
.source "AutoVideoModuleProxy.java"


# static fields
.field public static final FAST_RUN_VIDEO:Ljava/lang/String; = "android.camera.action.SHORTCUT_VIDEO"

.field private static final TAG:Ljava/lang/String; = "CAM_AutoVideo"


# instance fields
.field private beautyValue:Ljava/lang/String;

.field private listKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private mUI:Lcom/android/camera/ui/SeekBarControlUI;

.field private markValue:[Ljava/lang/String;

.field private videoSize_720:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 6

    .line 42
    invoke-direct {p0, p1}, Lcom/android/camera/VideoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    const-string v0, "0"

    const-string v1, "2"

    const-string v2, "4"

    const-string v3, "6"

    const-string v4, "8"

    const-string v5, "10"

    .line 35
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy;->markValue:[Ljava/lang/String;

    .line 37
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy;->listKey:Ljava/util/List;

    const-string p1, "1280x720"

    .line 38
    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy;->videoSize_720:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/AutoVideoModuleProxy;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/AutoVideoModuleProxy;)Z
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->isVideoBeauty()Z

    move-result p0

    return p0
.end method

.method private applyFlash(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/lang/String;)V
    .locals 1

    .line 169
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyFlash: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_AutoVideo"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p0, "on"

    .line 171
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-nez p0, :cond_2

    const-string p0, "off"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 178
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 173
    :cond_2
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 174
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

    .line 195
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 196
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->isSupportedWideAngleSetting(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 197
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-nez p0, :cond_2

    .line 198
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportWideAngleModule()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_wide_angle_state_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :try_start_0
    const-string v0, "on"

    .line 202
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 203
    sget-object p0, Lcom/android/camera/CaptureModule;->fishEyeRectifyEnable2:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 205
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

    .line 207
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private isVideoBeauty()Z
    .locals 1

    .line 280
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    return p0
.end method

.method private setVideoBeautyUI()V
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    if-eqz v0, :cond_1

    .line 267
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->isVideoBeauty()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setParentViewVisibility(Z)V

    .line 268
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->isVideoBeauty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBarUIVisibility()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 274
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    .line 131
    invoke-super {p0, p1}, Lcom/android/camera/VideoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 133
    :try_start_0
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->isVideoBeauty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 134
    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "CAM_AutoVideo"

    if-eqz v0, :cond_0

    .line 135
    :try_start_1
    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "previewOrientation"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_video_face_beauty_control_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "video videoFaceBeautyControl = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "auto"

    .line 140
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 141
    sget-object p0, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string v2, "manual"

    .line 142
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 143
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_video_beauty_key"

    iget v3, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    .line 144
    sget-object v2, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 145
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "video beautyValue = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 147
    :cond_2
    sget-object p0, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 151
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

.method public init()V
    .locals 7

    const-string v0, "initAutoVideoModuleUI"

    const-string v1, "CAM_AutoVideo"

    .line 46
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.camera.action.SHORTCUT_VIDEO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/android/camera/AutoVideoModuleProxy;->initVideoShutterButton()V

    .line 50
    :cond_0
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->init()V

    .line 51
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportVideoBeauty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v2, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {p0}, Lcom/android/camera/AutoVideoModuleProxy;->initBeautyVideoUI()V

    .line 53
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 54
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->isVideoBeauty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportedVideoArceis()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 55
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_video_arceis_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget v3, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    const-string v4, "pref_camera2_video_beauty_key"

    invoke-virtual {v2, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "0"

    .line 57
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "on"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 58
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initAutoVideoModuleUI videoArceis = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " beautyValue = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v4, v3, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 65
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 66
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 67
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method

.method public initBeautyVideoUI()V
    .locals 4

    .line 71
    new-instance v0, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1209a2

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_video_beauty_key"

    invoke-direct {v0, v2, v1}, Lcom/android/camera/ui/SelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iget-object v1, p0, Lcom/android/camera/AutoVideoModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v0, Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v3, p0, Lcom/android/camera/AutoVideoModuleProxy;->listKey:Ljava/util/List;

    invoke-direct {v0, v1, v3}, Lcom/android/camera/ui/SeekBarControlUI;-><init>(Lcom/android/camera/CameraActivity;Ljava/util/List;)V

    iput-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    .line 74
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    .line 75
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoVideoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/AutoVideoModuleProxy$1;-><init>(Lcom/android/camera/AutoVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 90
    invoke-direct {p0}, Lcom/android/camera/AutoVideoModuleProxy;->setVideoBeautyUI()V

    return-void
.end method

.method public initVideoShutterButton()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoBtnPlayVisible(Z)V

    .line 186
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 2

    .line 159
    iput p1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    const-string p1, "start previewOrientation mOrientation"

    const-string v0, "CAM_AutoVideo"

    .line 160
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraState()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 162
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v1}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set previewOrientation"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    iget p0, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 7

    .line 95
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "pref_camera2_ruler_view_key"

    const/4 v2, 0x0

    const-string v3, "pref_camera2_video_arceis_key"

    const-string v4, "pref_camera2_video_beauty_key"

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v5, v2

    :goto_0
    const-string p1, "CAM_AutoVideo"

    const-string v0, "on"

    const-string v6, "0"

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_1

    .line 100
    :pswitch_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 101
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->isSupportedVideoArceis()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 102
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    iget v5, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v3, v4, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 103
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "KEY_VIDEO_ARCEIS gogogo "

    .line 104
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v1, 0x7f120951

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    .line 106
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget v0, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {p1, v4, v6, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 107
    iget-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    .line 108
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0, v2}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    goto :goto_1

    .line 113
    :pswitch_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 114
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportedVideoArceis()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 115
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget v5, p0, Lcom/android/camera/VideoModuleProxy;->mCameraId:I

    invoke-virtual {v2, v4, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/camera/AutoVideoModuleProxy;->beautyValue:Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 116
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "KEY_VIDEO_BEAUTY gogogo "

    .line 117
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v0, 0x7f120950

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    .line 119
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "off"

    invoke-virtual {p0, v3, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_1

    .line 97
    :pswitch_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    :cond_3
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x486a12a4 -> :sswitch_2
        0x843b54e -> :sswitch_1
        0x9b8b10f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onVideoRecordingStart()V
    .locals 2

    .line 213
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onVideoRecordingStart()V

    .line 214
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoVideoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/AutoVideoModuleProxy$2;-><init>(Lcom/android/camera/AutoVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onVideoRecordingStop()V
    .locals 2

    .line 231
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->onVideoRecordingStop()V

    .line 232
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoVideoModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/AutoVideoModuleProxy$3;-><init>(Lcom/android/camera/AutoVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 1

    .line 259
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportVideoBeauty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 261
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    :cond_0
    return-void
.end method

.method public setFaceBeautyBtnVisible(Z)V
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 249
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 250
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 252
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 253
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    :goto_0
    return-void
.end method

.method public unInit()V
    .locals 2

    .line 289
    invoke-super {p0}, Lcom/android/camera/VideoModuleProxy;->unInit()V

    .line 290
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoVideoModuleProxy$4;

    invoke-direct {v1, p0}, Lcom/android/camera/AutoVideoModuleProxy$4;-><init>(Lcom/android/camera/AutoVideoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public uninitVideoShutterButton()V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoBtnPlayVisible(Z)V

    .line 191
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    return-void
.end method
