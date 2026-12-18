.class public Lcom/android/camera/settings/picturesize/PictureSize;
.super Lcom/android/camera/SettingsBase;
.source "PictureSize.java"


# instance fields
.field TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsBase;-><init>(Lcom/android/camera/CameraActivity;)V

    const-string p1, "CAM_PictureSize"

    .line 10
    iput-object p1, p0, Lcom/android/camera/settings/picturesize/PictureSize;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    .line 31
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_picturesize_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected initUI()V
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
