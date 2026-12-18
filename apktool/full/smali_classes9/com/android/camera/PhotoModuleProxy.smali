.class public Lcom/android/camera/PhotoModuleProxy;
.super Lcom/android/camera/ModuleProxyBase;
.source "PhotoModuleProxy.java"

# interfaces
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field public static final AUTONIGHT_ROW_INDEX:I = 0x6

.field public static final FRONT_20M_ROW_INDEX:I = 0x9

.field public static final INVALID_ROW_INDEX:I = -0x1

.field public static final SCENE_RECOGNITION_ROW_INDEX:I = 0x7

.field private static final STATE_PREVIEW:I = 0x0

.field private static final TAG:Ljava/lang/String; = "CAM_PhotoModuleProxy"

.field public static final VOLUME_KEY_INDEX:I = 0x4


# instance fields
.field protected arrayIcons:[I

.field protected arrayKey:[Ljava/lang/String;

.field protected arrayWhichRow:[I

.field protected flashIcon:Lcom/android/camera/ui/FlashSwitcher;

.field protected formatIcon:Lcom/android/camera/ui/FormatSwitcher;

.field protected hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

.field public listKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field protected mCameraId:I

.field public mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

.field private mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

.field protected mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

.field protected mSlideBeans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation
.end field

.field protected mSupportedSettings:[Lcom/android/camera/ISettings;

.field public markValue:[Ljava/lang/String;

.field protected modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

.field protected ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

.field protected timeIcon:Lcom/android/camera/ui/TimeSwitcher;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 6

    .line 93
    invoke-direct {p0, p1}, Lcom/android/camera/ModuleProxyBase;-><init>(Lcom/android/camera/CameraActivity;)V

    const/4 p1, 0x0

    .line 69
    iput p1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    const-string v0, "0"

    const-string v1, "2"

    const-string v2, "4"

    const-string v3, "6"

    const-string v4, "8"

    const-string v5, "10"

    .line 70
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->markValue:[Ljava/lang/String;

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->listKey:Ljava/util/List;

    .line 88
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-void
.end method

.method private getFaceBeautyIndex()I
    .locals 3

    .line 748
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "auto"

    if-nez p0, :cond_0

    .line 751
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    move-object p0, v1

    .line 754
    :cond_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const-string v0, "manual"

    .line 756
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    .line 761
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FaceBeauty value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "; index = "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "CAM_PhotoModuleProxy"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private getOptimalPreviewSize(Landroid/util/Size;[Landroid/util/Size;)Landroid/util/Size;
    .locals 9

    .line 320
    array-length v0, p2

    new-array v0, v0, [Landroid/graphics/Point;

    .line 322
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-double v1, v1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-double v3, p1

    div-double/2addr v1, v3

    .line 324
    array-length p1, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, p1, :cond_0

    aget-object v5, p2, v3

    add-int/lit8 v6, v4, 0x1

    .line 325
    new-instance v7, Landroid/graphics/Point;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v5

    invoke-direct {v7, v8, v5}, Landroid/graphics/Point;-><init>(II)V

    aput-object v7, v0, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_0

    .line 328
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-static {p1, v0, v1, v2, p0}, Lcom/android/camera/util/CameraUtil;->getOptimalPreviewSize(Landroid/app/Activity;[Landroid/graphics/Point;DI)I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    .line 329
    :cond_1
    aget-object p0, p2, p0

    :goto_1
    return-object p0
.end method

.method private parsePictureSize(Ljava/lang/String;)Landroid/util/Size;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 p0, 0x78

    .line 313
    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/4 v0, 0x0

    .line 314
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 p0, p0, 0x1

    .line 315
    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 316
    new-instance p1, Landroid/util/Size;

    invoke-direct {p1, v0, p0}, Landroid/util/Size;-><init>(II)V

    return-object p1
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    .line 400
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    if-nez p0, :cond_0

    const-string p0, "CAM_PhotoModuleProxy"

    const-string p1, "applySettingsToCameraDevice, mSupportedSettings = null"

    .line 401
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 403
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 405
    :try_start_0
    invoke-interface {v2, p1}, Lcom/android/camera/ISettings;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 407
    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_2
    return-void
.end method

.method public changeRotateToastLayout()V
    .locals 0

    .line 373
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz p0, :cond_0

    .line 374
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->changeRotateToastLayout()V

    :cond_0
    return-void
.end method

.method public checkRestartSessionByPicturesize()Z
    .locals 1

    .line 714
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getPictureSize()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "5632x4224"

    .line 715
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "4224x5632"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public closeModePopupList()V
    .locals 0

    .line 485
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz p0, :cond_0

    .line 486
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->closeAllPopup()V

    :cond_0
    return-void
.end method

.method public closeSettingPopupList()Z
    .locals 0

    .line 491
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz p0, :cond_0

    .line 492
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getCameraID()I
    .locals 5

    .line 160
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 161
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.camera.action.SHORTCUT_SELFIE"

    .line 162
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getIsFirstRunShortCut()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    .line 163
    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 164
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    const-string v2, "android.camera.action.SHORTCUT_BOKEH"

    .line 166
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getIsFirstRunShortCut()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 167
    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 168
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 171
    :cond_1
    :goto_0
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    const-string v2, ""

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 172
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainIdZoom()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    goto :goto_1

    .line 175
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getMainIdZoom()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 178
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v3, 0xc

    if-eq v3, v0, :cond_5

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getBackBokehCameraId()I

    move-result v3

    if-ne v0, v3, :cond_5

    .line 179
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v3, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 180
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/camera/CaptureUI;->getCameraIdByZoomState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 181
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 184
    :cond_5
    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    return p0
.end method

.method public getCloseButtonView()Landroid/widget/TextView;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFaceBeautySlideBean()Lcom/android/camera/ui/SlideBean;
    .locals 11

    const v0, 0x7f0801a2

    const v1, 0x7f0801a4

    const v2, 0x7f08019e

    .line 739
    filled-new-array {v2, v0, v1}, [I

    move-result-object v7

    .line 740
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120890

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 741
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030045

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 742
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030046

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    .line 743
    invoke-direct {p0}, Lcom/android/camera/PhotoModuleProxy;->getFaceBeautyIndex()I

    move-result v8

    const-string v9, "pref_camera2_photo_face_beauty_control_key"

    const/4 v10, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    return-object v0
.end method

.method public getGLSurfaceThumbBitmap()Ljava/lang/Object;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 12

    const-string v0, "pref_camera2_photo_aspect_ratio_key"

    const-string v1, "4080x3072"

    .line 199
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    iput v2, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 200
    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v2

    .line 201
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f120664

    if-nez v3, :cond_0

    .line 203
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 204
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    invoke-virtual {v5, v0, v3, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 206
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_front_picturesize_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 207
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "set_for_front_resolution"

    const/4 v6, 0x0

    invoke-static {v2, v5, v6}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 208
    iget-object v5, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->isHighConfigurationCamera()Z

    move-result v5

    const/4 v7, 0x1

    xor-int/2addr v5, v7

    if-eqz v0, :cond_1

    const-string v8, "0"

    .line 209
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    if-lez v2, :cond_4

    :cond_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 210
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 211
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v2, 0xc

    if-ne v2, v0, :cond_4

    :cond_3
    move v6, v7

    .line 212
    :cond_4
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v2

    const v7, 0x7f120665

    const/16 v8, 0x8

    const v9, 0x7f120663

    const/4 v10, 0x0

    if-eq v0, v2, :cond_19

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getBackBokehCameraId()I

    move-result v2

    if-ne v0, v2, :cond_5

    goto/16 :goto_6

    .line 223
    :cond_5
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v2

    if-ne v0, v2, :cond_11

    .line 224
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "4608x3456"

    const-string v4, "2304x1728"

    const-string v11, "3264x2448"

    if-eqz v0, :cond_8

    if-eqz v5, :cond_6

    move-object v10, v11

    goto :goto_1

    :cond_6
    if-eqz v6, :cond_7

    move-object v10, v2

    goto :goto_1

    :cond_7
    move-object v10, v4

    goto :goto_1

    .line 226
    :cond_8
    :try_start_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    if-eqz v5, :cond_9

    const-string v0, "3264x1836"

    goto :goto_0

    :cond_9
    if-eqz v6, :cond_a

    const-string v0, "4608x2592"

    goto :goto_0

    :cond_a
    const-string v0, "2304x1296"

    :goto_0
    move-object v10, v0

    goto :goto_1

    .line 228
    :cond_b
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    if-eqz v5, :cond_c

    const-string v0, "3264x1468"

    goto :goto_0

    :cond_c
    if-eqz v6, :cond_d

    const-string v0, "4608x2072"

    goto :goto_0

    :cond_d
    const-string v0, "2304x1036"

    goto :goto_0

    .line 231
    :cond_e
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v8, :cond_1d

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eqz v5, :cond_f

    move-object v10, v11

    goto/16 :goto_8

    :cond_f
    if-eqz v6, :cond_10

    goto :goto_3

    :cond_10
    move-object v10, v4

    goto/16 :goto_8

    .line 234
    :cond_11
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_15

    .line 235
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v2, "2592x1944"

    if-eqz v0, :cond_12

    move-object v10, v2

    goto :goto_2

    .line 237
    :cond_12
    :try_start_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v10, "2592x1458"

    goto :goto_2

    .line 239
    :cond_13
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v10, "2592x1166"

    .line 242
    :cond_14
    :goto_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v8, :cond_1d

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_1d

    :goto_3
    move-object v10, v2

    goto/16 :goto_8

    .line 245
    :cond_15
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    if-ne v0, v2, :cond_1d

    .line 246
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v2, "1600x1200"

    if-eqz v0, :cond_16

    move-object v10, v2

    goto :goto_5

    .line 248
    :cond_16
    :try_start_3
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "1600x900"

    :goto_4
    move-object v10, v0

    goto :goto_5

    .line 250
    :cond_17
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "1600x720"

    goto :goto_4

    .line 253
    :cond_18
    :goto_5
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v8, :cond_1d

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_3

    .line 213
    :cond_19
    :goto_6
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    move-object v10, v1

    goto :goto_7

    .line 215
    :cond_1a
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v10, "4080x2296"

    goto :goto_7

    .line 217
    :cond_1b
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v10, "4080x1836"

    .line 220
    :cond_1c
    :goto_7
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v8, :cond_1d

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_1d

    move-object v10, v1

    :cond_1d
    :goto_8
    const-string v0, "CAM_PhotoModuleProxy"

    .line 257
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPictureSize mCameraId = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "; ratio = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; pictureSize = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0

    .line 262
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_picturesize_key"

    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1, v10, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return-object v10

    :catch_0
    move-exception p0

    .line 259
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->printStackTrace()V

    return-object v1
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 8

    .line 275
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 276
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v0

    .line 277
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const v3, 0x7f120664

    if-nez v1, :cond_0

    .line 279
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    invoke-virtual {v4, v2, v1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 282
    :cond_0
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v2

    const/16 v4, 0x8

    const v5, 0x7f120665

    const v6, 0x7f120663

    const/4 v7, 0x0

    if-eq v0, v2, :cond_5

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 283
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v2

    if-eq v0, v2, :cond_5

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 284
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_1

    goto :goto_1

    .line 295
    :cond_1
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    if-ne v0, v2, :cond_9

    .line 296
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "1600x1200"

    if-eqz v0, :cond_2

    move-object v7, v2

    goto :goto_0

    .line 298
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v7, "1600x900"

    goto :goto_0

    .line 300
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v7, "1600x720"

    .line 303
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v4, :cond_9

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3

    .line 285
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "1440x1080"

    if-eqz v0, :cond_6

    move-object v7, v2

    goto :goto_2

    .line 287
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v7, "1920x1080"

    goto :goto_2

    .line 289
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v7, "1920x864"

    .line 292
    :cond_8
    :goto_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v4, :cond_9

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_9

    :goto_3
    move-object v7, v2

    .line 307
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPreviewSize mCameraId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "; ratio = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "; previewSize = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_PhotoModuleProxy"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v7
.end method

.method protected getSettingsRowArray()[I
    .locals 5

    .line 515
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    .line 517
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    .line 519
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f030000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 521
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->arrayIcons:[I

    const/4 v1, 0x0

    move v2, v1

    .line 522
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 523
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayIcons:[I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 525
    :cond_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 526
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    return-object p0
.end method

.method public getSlideBeans()Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation

    .line 767
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 768
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 769
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1204c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getDrawableList()[I

    move-result-object v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getCurrentIndex()I

    move-result v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getKey()Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getNeedCameraId()Z

    move-result v9

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 770
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 772
    :cond_1
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    if-eqz v0, :cond_2

    .line 773
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1206f1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/TimeSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 774
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 776
    :cond_2
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    if-eqz v0, :cond_3

    .line 777
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120662

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/RatioSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 778
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 780
    :cond_3
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    if-eqz v0, :cond_4

    .line 781
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120381

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/HDRSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 782
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 785
    :cond_4
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v1

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_5

    .line 786
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getFaceBeautySlideBean()Lcom/android/camera/ui/SlideBean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 788
    :cond_5
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSlideBeans()Ljava/util/List;
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getSlideBeans()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;
    .locals 0

    .line 512
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-object p0
.end method

.method public hideSettingToast()V
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_0

    .line 367
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 368
    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_0
    return-void
.end method

.method public init()V
    .locals 5

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->initSupportedSettings()V

    .line 103
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->initSettingList()V

    .line 104
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->initPrivateUI()V

    .line 106
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f09030a

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    .line 107
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0903ab

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    .line 108
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v2

    const v3, 0x7f0903aa

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    .line 109
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v4, Lcom/android/camera/PhotoModuleProxy$1;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/android/camera/PhotoModuleProxy$1;-><init>(Lcom/android/camera/PhotoModuleProxy;Lcom/android/camera/ui/RotateImageView;Landroid/widget/ImageButton;Landroid/widget/ImageButton;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 121
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 4

    const-string v0, "CAM_PhotoModuleProxy"

    const-string v1, "initPrivateUI"

    .line 433
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 435
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 436
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0xb

    if-eq v3, v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 437
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const/16 v3, 0xc

    if-eq v3, v1, :cond_0

    .line 438
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v3, v2}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 439
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 442
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    .line 444
    new-instance v1, Lcom/android/camera/ui/TimeSwitcher;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v3}, Lcom/android/camera/ui/TimeSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    .line 445
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 447
    new-instance v1, Lcom/android/camera/ui/RatioSwitcher;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v3, v2}, Lcom/android/camera/ui/RatioSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    .line 448
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 450
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const/16 v2, 0x8

    if-ne v2, v1, :cond_1

    .line 451
    new-instance v1, Lcom/android/camera/ui/FormatSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/ui/FormatSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->formatIcon:Lcom/android/camera/ui/FormatSwitcher;

    .line 452
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 455
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 456
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v1

    const/4 v2, 0x2

    if-ne v2, v1, :cond_3

    .line 457
    :cond_2
    new-instance v1, Lcom/android/camera/ui/HDRSwitcher;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/ui/HDRSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->hdrIcon:Lcom/android/camera/ui/HDRSwitcher;

    .line 458
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 461
    :cond_3
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v2, v1, :cond_4

    .line 463
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Landroid/view/View;F)V

    goto :goto_0

    .line 465
    :cond_4
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 466
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 467
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 468
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v1

    if-ne v0, v1, :cond_5

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraUI;->hideFlash()V

    :cond_5
    :goto_0
    return-void
.end method

.method protected initSettingList()V
    .locals 5

    .line 501
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getSettingsRowArray()[I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/PhotoModuleProxy;->setSettingsRowArray([I)V

    .line 502
    new-instance v0, Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    iget-object v4, p0, Lcom/android/camera/PhotoModuleProxy;->arrayIcons:[I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/camera/ui/CameraSettingPopupList;-><init>(Landroid/content/Context;[Ljava/lang/String;[I[I)V

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    .line 503
    new-instance v0, Lcom/android/camera/ui/SpecialCameraPopup;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/ui/SpecialCameraPopup;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 11

    const-string v0, "CAM_PhotoModuleProxy"

    const-string v1, "initSupportedSettings"

    .line 415
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 417
    new-instance v1, Lcom/android/camera/settings/flash/Flash;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v0}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v0}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/frontboken/FrontBoken;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v0}, Lcom/android/camera/settings/frontboken/FrontBoken;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v4, Lcom/android/camera/settings/focus/Focus;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v4, v0}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v5, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v0}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v6, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v6, v0}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v7, Lcom/android/camera/settings/extrafeature/ExtraFeature;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v7, v0}, Lcom/android/camera/settings/extrafeature/ExtraFeature;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v8, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v8, v0}, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v9, Lcom/android/camera/settings/volumekey/VolumeKey;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v9, v0}, Lcom/android/camera/settings/volumekey/VolumeKey;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v10, Lcom/android/camera/settings/watermark/WaterMark;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v10, v0}, Lcom/android/camera/settings/watermark/WaterMark;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array/range {v1 .. v10}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 423
    :goto_0
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 424
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public isChangeBeautyStatus()Z
    .locals 3

    .line 730
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    const-string v2, "pref_camera2_beauty_change_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    if-nez v0, :cond_0

    .line 732
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v2, v1, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const/4 p0, 0x1

    return p0

    .line 735
    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isModePopupShow()Z
    .locals 0

    .line 708
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    if-eqz p0, :cond_0

    .line 709
    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSDCardMounted(Z)V
    .locals 4

    .line 630
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isSDCardMounted "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_PhotoModuleProxy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "sdCardMounted setting icon is null"

    .line 632
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 636
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_3

    .line 637
    aget-object v2, v2, v0

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 638
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSDCardMounted camera savepathkey i="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1

    .line 639
    iget-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    const/4 v2, 0x3

    aput v2, p1, v0

    goto :goto_1

    .line 640
    :cond_1
    iget-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    const/4 v2, -0x1

    aput v2, p1, v0

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 644
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length p1, p1

    if-ne v0, p1, :cond_4

    const-string p1, "can\'t find pref camera2 savepath key"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    :cond_4
    iget-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public isSDCardUpdate()V
    .locals 0

    .line 0
    return-void
.end method

.method public isSettingItemShow(Ljava/lang/String;)Z
    .locals 4

    .line 618
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, v1

    .line 619
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 620
    aget-object v2, v2, v0

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 621
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aget v2, v2, v0

    if-gez v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v1
.end method

.method public isSettingPopupShow()Z
    .locals 0

    .line 703
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz p0, :cond_0

    .line 704
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public needRemoveSettingItems()V
    .locals 7

    const-string v0, "needRemoveSettingItems"

    const-string v1, "CAM_PhotoModuleProxy"

    .line 539
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "setting icon is null"

    .line 541
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 544
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    .line 545
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 546
    :goto_0
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_19

    .line 547
    aget-object v3, v3, v2

    const-string v4, "pref_camera2_savepath_key"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_2

    .line 548
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 550
    :cond_2
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v5, "pref_camera2_selfiemirror_key"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    if-nez v0, :cond_3

    .line 552
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    goto :goto_1

    .line 554
    :cond_3
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v3

    if-nez v3, :cond_4

    .line 555
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    goto :goto_1

    .line 557
    :cond_4
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    const/16 v5, 0x8

    aput v5, v3, v2

    .line 561
    :cond_5
    :goto_1
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v5, "pref_camera2_watermark_key"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const v5, 0x7f050043

    if-eqz v3, :cond_6

    if-eqz v0, :cond_6

    .line 562
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 564
    :cond_6
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v6, "pref_camera2_time_watermark_key"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    if-eqz v0, :cond_7

    .line 565
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 566
    :cond_7
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v3

    if-nez v3, :cond_9

    :cond_8
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 568
    :cond_9
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v5, "pref_camera2_scene_recognition_key"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "on"

    if-eqz v3, :cond_f

    .line 569
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f05004a

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_a

    .line 570
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    goto :goto_3

    .line 571
    :cond_a
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x13

    if-eq v3, v6, :cond_e

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 572
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0xc

    if-ne v3, v6, :cond_b

    goto :goto_2

    .line 575
    :cond_b
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v3}, Lcom/android/camera/util/CameraUtil;->isSupportedWideAngleSetting(Landroid/content/Context;)Z

    move-result v3

    const/4 v6, 0x7

    if-eqz v3, :cond_d

    .line 576
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 577
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    goto :goto_3

    .line 579
    :cond_c
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v6, v3, v2

    goto :goto_3

    .line 582
    :cond_d
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v6, v3, v2

    goto :goto_3

    .line 573
    :cond_e
    :goto_2
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 586
    :cond_f
    :goto_3
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v6, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 587
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 589
    :cond_10
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v6, "pref_camera2_48M_key"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v6, 0x9

    if-eqz v3, :cond_13

    .line 590
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v3

    if-eqz v3, :cond_12

    if-nez v0, :cond_12

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 592
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-nez v3, :cond_12

    .line 593
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_4

    .line 596
    :cond_11
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v6, v3, v2

    goto :goto_5

    .line 594
    :cond_12
    :goto_4
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    goto :goto_5

    .line 598
    :cond_13
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v5, "pref_camera2_20M_back_key"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 599
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050028

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_14

    if-nez v0, :cond_14

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 601
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eqz v3, :cond_15

    .line 602
    :cond_14
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    .line 605
    :cond_15
    :goto_5
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v3, v3, v2

    const-string v5, "pref_camera2_20M_front_key"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 606
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f050029

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_17

    if-eqz v0, :cond_17

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 608
    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_6

    .line 611
    :cond_16
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v6, v3, v2

    goto :goto_7

    .line 609
    :cond_17
    :goto_6
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v4, v3, v2

    :cond_18
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 615
    :cond_19
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 473
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 474
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 477
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 478
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    return v1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    const-string p0, "CAM_PhotoModuleProxy"

    const-string p1, "onConfigurationChanged"

    .line 723
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMediaSaved(Landroid/net/Uri;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->closeSettingPopupList()Z

    .line 151
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->closeModePopupList()V

    return-void
.end method

.method public onPictureTaken([B)V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 2

    .line 338
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->closeSettingPopupList()Z

    .line 339
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->closeModePopupList()V

    .line 340
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/PhotoModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/PhotoModuleProxy$2;-><init>(Lcom/android/camera/PhotoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 346
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->takePicture()V

    .line 347
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_ruler_view_key"

    const-string v1, "off"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 2

    const-string v0, "CAM_PhotoModuleProxy"

    const-string v1, "onShutterButtonLongClick"

    .line 356
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120542

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-virtual {p0, v0}, Lcom/android/camera/PhotoModuleProxy;->showSettingToast(Ljava/lang/String;)V

    return-void
.end method

.method public postInit()V
    .locals 0

    .line 126
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->needRemoveSettingItems()V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 0

    .line 0
    return-void
.end method

.method protected setSettingsRowArray([I)V
    .locals 0

    .line 534
    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    return-void
.end method

.method public showSettingToast(Ljava/lang/String;)V
    .locals 0

    .line 362
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI;->showSettingToast(Ljava/lang/String;)V

    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 9

    .line 662
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 663
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchCamera to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_PhotoModuleProxy"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraState()I

    move-result v1

    if-gez v1, :cond_0

    return-void

    .line 665
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraState()I

    .line 666
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    .line 667
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    .line 670
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0xe

    const/16 v5, 0x8

    const/4 v6, 0x2

    const-string v7, "pref_camera2_id_key"

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    if-eq v1, v6, :cond_1

    if-eq v1, v5, :cond_1

    if-eq v1, v4, :cond_1

    .line 675
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v7, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 676
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->hideModeFirstRunDialog()V

    .line 677
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void

    .line 679
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v2, v8}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_2

    if-eq v1, v6, :cond_2

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_2

    .line 684
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v7, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 685
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void

    :cond_2
    const/4 v1, 0x1

    .line 688
    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->closeCamera(Z)V

    .line 689
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    .line 690
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v7, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 691
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->clearPrivateUI()V

    .line 692
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/PhotoModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/PhotoModuleProxy$3;-><init>(Lcom/android/camera/PhotoModuleProxy;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 700
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    return-void
.end method

.method public unInit()V
    .locals 1

    .line 135
    invoke-super {p0}, Lcom/android/camera/ModuleProxyBase;->unInit()V

    .line 136
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method
