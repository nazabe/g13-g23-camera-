.class public Lcom/android/camera/settings/facebeauty/FaceBeauty;
.super Lcom/android/camera/SettingsBase;
.source "FaceBeauty.java"

# interfaces
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_FaceBeauty"


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsBase;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 23
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/android/camera/SettingsBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 59
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-super {p0, p1}, Lcom/android/camera/SettingsBase;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 65
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_beauty_skin_key"

    invoke-virtual {v1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    .line 66
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 68
    iget-object p0, p0, Lcom/android/camera/SettingsBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isLongShot()Z

    const-string p0, "auto"

    .line 72
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "6"

    goto :goto_0

    :cond_1
    const-string p0, "manual"

    .line 74
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 75
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, "0"

    .line 79
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "beauty_skin = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_FaceBeauty"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :try_start_0
    sget-object v0, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 88
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_1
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
    .locals 1

    .line 53
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method
