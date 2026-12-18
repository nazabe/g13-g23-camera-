.class public abstract Lcom/android/camera/SettingsBase;
.super Ljava/lang/Object;
.source "SettingsBase.java"

# interfaces
.implements Lcom/android/camera/ISettings;


# instance fields
.field protected mActivity:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/android/camera/SettingsBase;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 0
    return-void
.end method

.method public init()V
    .locals 0

    .line 16
    invoke-virtual {p0}, Lcom/android/camera/SettingsBase;->readPreference()V

    .line 17
    invoke-virtual {p0}, Lcom/android/camera/SettingsBase;->initUI()V

    return-void
.end method

.method protected abstract initUI()V
.end method

.method protected abstract readPreference()V
.end method

.method protected abstract resetSelfSetting()V
.end method

.method public unInit()V
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/android/camera/SettingsBase;->resetSelfSetting()V

    return-void
.end method
