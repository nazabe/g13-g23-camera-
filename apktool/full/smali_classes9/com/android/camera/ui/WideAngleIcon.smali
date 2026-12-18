.class public Lcom/android/camera/ui/WideAngleIcon;
.super Lcom/android/camera/ui/RotateImageView;
.source "WideAngleIcon.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# instance fields
.field private final TAG:Ljava/lang/String;

.field public mContext:Landroid/content/Context;

.field public mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

.field public mHasOpen:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;)V

    const-string v0, "CAM_WideAngleIcon"

    .line 17
    iput-object v0, p0, Lcom/android/camera/ui/WideAngleIcon;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    .line 24
    iput-object p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    .line 25
    invoke-direct {p0}, Lcom/android/camera/ui/WideAngleIcon;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "CAM_WideAngleIcon"

    .line 17
    iput-object p2, p0, Lcom/android/camera/ui/WideAngleIcon;->TAG:Ljava/lang/String;

    const/4 p2, 0x0

    .line 18
    iput-boolean p2, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    .line 30
    iput-object p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/android/camera/ui/WideAngleIcon;-><init>(Landroid/content/Context;)V

    .line 35
    iput-object p2, p0, Lcom/android/camera/ui/WideAngleIcon;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    return-void
.end method

.method private init()V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/android/camera/ui/WideAngleIcon;->controlWideAngleIcon()V

    .line 41
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method


# virtual methods
.method public controlWideAngleIcon()V
    .locals 2

    .line 82
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    .line 83
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    const v0, 0x7f0801bc

    .line 85
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    const v0, 0x7f0801bb

    .line 90
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 47
    iget-object p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 48
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 52
    :cond_0
    iget-boolean p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    const-string v0, "pref_camera2_wide_angle_state_key"

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    .line 54
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "off"

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    const p1, 0x7f0801bb

    .line 55
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 57
    iput-boolean p1, p0, Lcom/android/camera/ui/WideAngleIcon;->mHasOpen:Z

    .line 58
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v1, "on"

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    const p1, 0x7f0801bc

    .line 59
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 61
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->closeSettingPopupList()Z

    :cond_2
    :goto_1
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 78
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 1

    .line 67
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_wide_angle_state_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/WideAngleIcon;->controlWideAngleIcon()V

    .line 70
    iget-object p0, p0, Lcom/android/camera/ui/WideAngleIcon;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->needRemoveSettingItems()V

    :goto_0
    return-void
.end method
