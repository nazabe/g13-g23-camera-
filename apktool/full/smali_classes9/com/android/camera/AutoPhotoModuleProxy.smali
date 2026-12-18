.class public Lcom/android/camera/AutoPhotoModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "AutoPhotoModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;
    }
.end annotation


# static fields
.field private static final BACK_64M_SIZE:Ljava/lang/String; = "9216x6912"

.field private static final FRONT_32M_SIZE:Ljava/lang/String; = "6528x4896"

.field private static final STREAM_TYPE_FULL_SIZE:I = 0x1

.field private static final STREAM_TYPE_INTER_SIZE:I = 0x2

.field private static final STREAM_TYPE_NOMARL_SIZE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "CAM_AutoPhoto"

.field public static isAutoSettingBeautyWhite:Z = false


# instance fields
.field private final ISO_THRESHOLD:I

.field private final ISO_THRESHOLD_FULL:I

.field private defaultValue:Ljava/lang/String;

.field private hdrState:Ljava/lang/String;

.field private listKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentStreamType:I

.field private mStreamTypeDefault:I

.field private mTakePicPending:Z

.field private mUI:Lcom/android/camera/ui/SeekBarControlUI;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    const/4 p1, 0x2

    .line 43
    iput p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    .line 44
    iput p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mStreamTypeDefault:I

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mTakePicPending:Z

    const/16 p1, 0x258

    .line 46
    iput p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->ISO_THRESHOLD:I

    const/16 p1, 0x1f4

    .line 47
    iput p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->ISO_THRESHOLD_FULL:I

    .line 50
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->listKey:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/AutoPhotoModuleProxy;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->defaultValue:Ljava/lang/String;

    return-object p0
.end method

.method private addPreviewDataCallback()V
    .locals 3

    .line 475
    new-instance v0, Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/AutoPhotoModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Lcom/android/camera/AutoPhotoModuleProxy$1;)V

    const-string v1, "CAM_AutoPhoto"

    const-string v2, "addPreviewDataCallback"

    .line 477
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const/16 v1, 0x23

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/CaptureModule;->addPreviewDataCallback(Lcom/android/camera/CaptureModule$PreviewDataListener;I)V

    return-void
.end method

.method private getInterpolationSize()Ljava/lang/String;
    .locals 4

    .line 187
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_48M_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "8000x6000"

    return-object p0

    .line 190
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_20M_front_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "5120x3840"

    if-eqz v0, :cond_1

    .line 191
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    .line 193
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v3, "pref_camera2_20M_back_key"

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 194
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v2

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private removePreviewDataCallback()V
    .locals 2

    const-string v0, "CAM_AutoPhoto"

    const-string v1, "removePreviewDataCallback"

    .line 484
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->removePreviewCallback()V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    .line 238
    invoke-super {p0, p1}, Lcom/android/camera/PhotoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 239
    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 242
    :cond_0
    sget-object v0, Lcom/android/camera/CaptureModule;->backlightfacedetect:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 243
    sget-object v0, Lcom/android/camera/CaptureModule;->backlightfacedetect:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 245
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    if-ne v1, v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 246
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050032

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/android/camera/CaptureModule;->streamType:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 247
    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 248
    sget-object v0, Lcom/android/camera/CaptureModule;->streamType:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v2, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 250
    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    .line 251
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/android/camera/CaptureModule;->extendModeScene:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, p0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 252
    sget-object p0, Lcom/android/camera/CaptureModule;->extendModeScene:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 0

    .line 202
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->getPictureSize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSeekBarControlUIVisible()Z
    .locals 0

    .line 402
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    if-eqz p0, :cond_0

    .line 403
    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBarControlVisibility()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public init()V
    .locals 3

    .line 124
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    .line 125
    invoke-virtual {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->initSelectItem()V

    .line 126
    new-instance v0, Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v2, p0, Lcom/android/camera/AutoPhotoModuleProxy;->listKey:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/ui/SeekBarControlUI;-><init>(Lcom/android/camera/CameraActivity;Ljava/util/List;)V

    iput-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    .line 127
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_beauty_skin_key"

    iget v2, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->defaultValue:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "6"

    .line 128
    iput-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->defaultValue:Ljava/lang/String;

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/AutoPhotoModuleProxy$1;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 157
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 158
    invoke-direct {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->addPreviewDataCallback()V

    .line 161
    :cond_1
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getQrCaptureUiManager()Lcom/android/camera/qrcode/QrCaptureUiManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->init()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected initSelectItem()V
    .locals 3

    .line 361
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 363
    new-instance v0, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1208d8

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_beauty_skin_key"

    invoke-direct {v0, v2, v1}, Lcom/android/camera/ui/SelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "CAM_AutoPhoto"

    const-string v2, "initSupportedSettings"

    .line 258
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 260
    new-instance v2, Lcom/android/camera/settings/flash/Flash;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v1}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/hdr/HDR;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v1}, Lcom/android/camera/settings/hdr/HDR;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v4, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v4, v1}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v5, Lcom/android/camera/settings/frontboken/FrontBoken;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v1}, Lcom/android/camera/settings/frontboken/FrontBoken;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v6, Lcom/android/camera/settings/focus/Focus;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v6, v1}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v7, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v7, v1}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v8, Lcom/android/camera/settings/aidetect/AIDetect;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v8, v1}, Lcom/android/camera/settings/aidetect/AIDetect;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v9, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v9, v1}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v10, Lcom/android/camera/settings/extrafeature/ExtraFeature;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v10, v1}, Lcom/android/camera/settings/extrafeature/ExtraFeature;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v11, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v11, v1}, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v12, Lcom/android/camera/settings/volumekey/VolumeKey;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v12, v1}, Lcom/android/camera/settings/volumekey/VolumeKey;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v13, Lcom/android/camera/settings/watermark/WaterMark;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v1}, Lcom/android/camera/settings/watermark/WaterMark;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v14, Lcom/android/camera/settings/aidetect/AIDetect;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v14, v1}, Lcom/android/camera/settings/aidetect/AIDetect;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v15, Lcom/android/camera/settings/wideangle/WideAngle;

    iget-object v1, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v15, v1}, Lcom/android/camera/settings/wideangle/WideAngle;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/facebeauty/FaceBeauty;

    move-object/from16 v16, v15

    iget-object v15, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v15}, Lcom/android/camera/settings/facebeauty/FaceBeauty;-><init>(Lcom/android/camera/CameraActivity;)V

    move-object/from16 v15, v16

    move-object/from16 v16, v1

    filled-new-array/range {v2 .. v16}, [Lcom/android/camera/ISettings;

    move-result-object v1

    iput-object v1, v0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v1, 0x0

    .line 267
    :goto_0
    iget-object v2, v0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 268
    aget-object v2, v2, v1

    invoke-interface {v2}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCaptureUIFindViewEnd()V
    .locals 1

    .line 466
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontSoftLightSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 467
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isFrontSoftFlashModeOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 468
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showFrontSoftLightView()V

    :cond_0
    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 2

    .line 225
    iput p1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    .line 226
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraState()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 227
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 228
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-object p1, p1, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v0, Lcom/android/camera/CaptureModule;->previewOrientation:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v1, p0, Lcom/android/camera/ModuleProxyBase;->mOrientation:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 229
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->startPreview()V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 1

    const-string p0, "CAM_AutoPhoto"

    const-string v0, "onPause"

    .line 357
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPictureTaken([B)V
    .locals 1

    .line 340
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPictureTaken mCurrentStreamType = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_AutoPhoto"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "CAM_AutoPhoto"

    const-string v1, "onResume"

    .line 350
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    iget v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mStreamTypeDefault:I

    iput v0, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 9

    .line 285
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "pref_camera2_google_lens_available_key"

    const-string v2, "pref_camera2_hdr_key"

    const-string v3, "pref_camera2_ruler_view_key"

    const-string v4, "pref_camera2_first_preview_frame_key"

    const/4 v5, 0x0

    const-string v6, "pref_camera2_beauty_skin_key"

    const/4 v7, 0x1

    const/4 v8, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v8, 0x5

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "pref_camera2_48M_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v8, 0x3

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v8, 0x2

    goto :goto_0

    :sswitch_4
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v8, v7

    goto :goto_0

    :sswitch_5
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    move v8, v5

    :goto_0
    const-string p1, "on"

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_1

    .line 327
    :pswitch_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 328
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy;->setGoogleLensBtnVisible(Z)V

    goto/16 :goto_1

    .line 295
    :pswitch_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p1, v2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 296
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->hideSettingToast()V

    goto :goto_1

    :pswitch_2
    const-string p1, "CAM_AutoPhoto"

    const-string v0, "48 Key change"

    .line 331
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    iget p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mStreamTypeDefault:I

    iput p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    goto :goto_1

    .line 321
    :pswitch_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v7

    invoke-virtual {p0, v1}, Lcom/android/camera/AutoPhotoModuleProxy;->setGoogleLensBtnVisible(Z)V

    .line 323
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v7

    invoke-virtual {v1, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 324
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v7

    invoke-virtual {p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy;->setFilterBtnVisible(Z)V

    goto :goto_1

    .line 288
    :pswitch_4
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 287
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 289
    iget-boolean p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mTakePicPending:Z

    if-eqz p1, :cond_6

    .line 290
    iput-boolean v5, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mTakePicPending:Z

    .line 291
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->takePicture()V

    goto :goto_1

    .line 301
    :pswitch_5
    iget-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p1}, Lcom/android/camera/ui/SeekBarControlUI;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 302
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/AutoPhotoModuleProxy$2;

    invoke-direct {v0, p0}, Lcom/android/camera/AutoPhotoModuleProxy$2;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68be3bae -> :sswitch_5
        -0x5a4c19a7 -> :sswitch_4
        -0x486a12a4 -> :sswitch_3
        -0x3edb1745 -> :sswitch_2
        -0x32f86d18 -> :sswitch_1
        -0x1e05c500 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onShutterButtonClick()V
    .locals 8

    .line 93
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    .line 94
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->checkRestartSessionByPicturesize()Z

    move-result v1

    .line 95
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v2

    .line 96
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "curent zoom = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, "needrestat = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mPrivewChangByIso = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_AutoPhoto"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-boolean v3, p0, Lcom/android/camera/ModuleProxyBase;->mPrivewChangByIso:Z

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    float-to-double v0, v2

    const-wide v6, 0x3fefae147ae147aeL    # 0.99

    cmpl-double v0, v0, v6

    if-ltz v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_2

    .line 98
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCurrentISO()I

    move-result v0

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onShutterButtonClick iso = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 102
    iget v1, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    const/16 v6, 0x258

    if-lt v0, v6, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    goto :goto_0

    :cond_1
    const/16 v6, 0x1f4

    if-lt v0, v6, :cond_0

    :goto_0
    if-eq v1, v2, :cond_2

    .line 108
    iput v2, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mCurrentStreamType:I

    .line 109
    iput-boolean v3, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mTakePicPending:Z

    .line 110
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    const-string v0, "onShutterButtonClick iso changed, restartSession"

    .line 111
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, v5}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    return-void

    .line 117
    :cond_2
    iput-boolean v5, p0, Lcom/android/camera/AutoPhotoModuleProxy;->mTakePicPending:Z

    .line 118
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onShutterButtonClick()V

    return-void
.end method

.method public onShutterButtonLongClick()V
    .locals 6

    const-string v0, "onShutterButtonLongClick"

    const-string v1, "CAM_AutoPhoto"

    .line 66
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_id_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 68
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_flashmode_key"

    invoke-virtual {v2, v3, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    .line 70
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 72
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 73
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 75
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->closeSettingPopupList()Z

    .line 76
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onShutterButtonLongClick mCameraId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " cameraLogicId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1

    const/4 v4, 0x1

    if-eq v0, v4, :cond_1

    if-eq v0, v3, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    const-string v3, "on"

    .line 81
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v2

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 82
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isSupportedWideAngleSetting(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 83
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportWideAngleModule()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    const-string v0, "onShutterButtonLongClick  captureBurst"

    .line 84
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05004d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureBurst()V

    .line 88
    :cond_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_ruler_view_key"

    const-string v1, "off"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_3
    return-void
.end method

.method public postInit()V
    .locals 0

    .line 169
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->postInit()V

    return-void
.end method

.method public setBeautyAttrs([I)V
    .locals 11

    const/4 v0, 0x1

    .line 373
    aget v1, p1, v0

    const/4 v2, 0x3

    .line 374
    aget v3, p1, v2

    const/4 v4, 0x4

    .line 375
    aget p1, p1, v4

    .line 376
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v5

    const-string v6, "pref_camera2_beauty_skin_key"

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 377
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "beauty setttings value = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "CAM_AutoPhoto"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v6, 0x5

    const/4 v8, 0x6

    const/16 v9, 0x2d

    const/16 v10, 0x41

    if-lt v1, v10, :cond_3

    if-gt v3, v9, :cond_1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x7

    move v5, v0

    goto :goto_1

    :cond_0
    move v5, v6

    goto :goto_1

    :cond_1
    if-ne p1, v0, :cond_2

    :goto_0
    move v4, v8

    :cond_2
    move v5, v4

    goto :goto_1

    :cond_3
    if-ge v1, v10, :cond_6

    const/16 v10, 0x32

    if-lt v1, v10, :cond_6

    if-gt v3, v9, :cond_4

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_4
    if-ne p1, v0, :cond_5

    move v2, v6

    :cond_5
    move v5, v2

    .line 391
    :cond_6
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setBeautyAttrs skin = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", age = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", value = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/AutoPhotoModuleProxy$3;

    invoke-direct {v0, p0, v5}, Lcom/android/camera/AutoPhotoModuleProxy$3;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;I)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setFaceBeautyBtnBackground(Z)V
    .locals 2

    .line 423
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$5;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$5;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setFaceBeautyBtnVisible(Z)V
    .locals 2

    .line 448
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$8;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$8;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setFilterBtnVisible(Z)V
    .locals 2

    .line 439
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$7;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$7;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setGoogleLensBtnVisible(Z)V
    .locals 2

    .line 431
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$6;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$6;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setSeekBarControlUIVisible(Z)V
    .locals 2

    .line 409
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/AutoPhotoModuleProxy$4;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/AutoPhotoModuleProxy$4;-><init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startQrDecode([B)V
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 499
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "startQrDecode, capture ui maybe null, isLowBatteryStatus = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_AutoPhoto"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 503
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getQrCaptureUiManager()Lcom/android/camera/qrcode/QrCaptureUiManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->onPreviewDataUpdate([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public unInit()V
    .locals 1

    const/4 v0, 0x0

    .line 175
    invoke-virtual {p0, v0}, Lcom/android/camera/AutoPhotoModuleProxy;->setSeekBarControlUIVisible(Z)V

    .line 177
    invoke-direct {p0}, Lcom/android/camera/AutoPhotoModuleProxy;->removePreviewDataCallback()V

    .line 179
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getQrCaptureUiManager()Lcom/android/camera/qrcode/QrCaptureUiManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->unInit()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :catch_0
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    return-void
.end method

.method protected unInitSupportedSettings()V
    .locals 4

    .line 273
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    if-eqz p0, :cond_1

    .line 274
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 275
    instance-of v3, v2, Lcom/android/camera/settings/hdr/HDR;

    if-eqz v3, :cond_0

    .line 276
    invoke-interface {v2}, Lcom/android/camera/ISettings;->unInit()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
