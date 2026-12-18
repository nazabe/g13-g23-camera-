.class public Lcom/android/camera/settings/wideangle/WideAngle;
.super Lcom/android/camera/SettingsBase;
.source "WideAngle.java"

# interfaces
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_WideAngle"


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsBase;-><init>(Lcom/android/camera/CameraActivity;)V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/android/camera/SettingsBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 60
    iget-object p0, p0, Lcom/android/camera/SettingsBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->isSupportedWideAngleSetting(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 61
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-nez p0, :cond_1

    .line 62
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportWideAngleModule()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_wide_angle_state_key"

    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected initUI()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected readPreference()V
    .locals 0

    .line 0
    return-void
.end method

.method protected resetSelfSetting()V
    .locals 0

    .line 0
    return-void
.end method
