.class public Lcom/android/camera/BackBokehModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "BackBokehModuleProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_BackBokeh"


# instance fields
.field private closeModule:Landroid/widget/TextView;

.field private defaultValue:Ljava/lang/String;

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isSwitchCamera:Z

.field private listKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private listKeyLightEffect:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field private mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

.field private mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field private mPreviewCallback:Lcom/android/camera/CaptureModule$PreviewDataListener;

.field private mSingleBlurRender:Lcom/android/camera/singleblur/SingleBlurRender;

.field private markValue:[Ljava/lang/String;

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 6

    .line 74
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 64
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy;->firstLines:Ljava/util/List;

    const-string v0, "0"

    const-string v1, "2"

    const-string v2, "4"

    const-string v3, "6"

    const-string v4, "8"

    const-string v5, "10"

    .line 65
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy;->markValue:[Ljava/lang/String;

    .line 66
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy;->listKey:Ljava/util/List;

    .line 67
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy;->listKeyLightEffect:Ljava/util/List;

    .line 577
    new-instance p1, Lcom/android/camera/BackBokehModuleProxy$8;

    invoke-direct {p1, p0}, Lcom/android/camera/BackBokehModuleProxy$8;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy;->mPreviewCallback:Lcom/android/camera/CaptureModule$PreviewDataListener;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/BackBokehModuleProxy;)Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->defaultValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/singleblur/SingleBlurRender;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->mSingleBlurRender:Lcom/android/camera/singleblur/SingleBlurRender;

    return-object p0
.end method

.method private backOrFrontClearSettings(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V
    .locals 3

    const-string v0, "CAM_BackBokeh"

    const/4 v1, 0x0

    .line 421
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-nez p2, :cond_0

    const-string p0, "Close backboken!"

    .line 411
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    :try_start_0
    sget-object p0, Lcom/android/camera/CaptureModule;->mVsdofKey:Landroid/hardware/camera2/CaptureRequest$Key;

    filled-new-array {v1}, [I

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 415
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :cond_0
    :try_start_1
    const-string p2, "Close frontboken!"

    .line 419
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    const-string v0, "pref_camera2_scene_recognition_key"

    invoke-virtual {p2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 421
    sget-object v0, Lcom/android/camera/CaptureModule;->frontBoken:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const-string v0, "on"

    .line 422
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 423
    sget-object p2, Lcom/android/camera/CaptureModule;->PicAutoEnable:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 425
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f050010

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 426
    sget-object p0, Lcom/android/camera/CaptureModule;->relightEnable:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 427
    sget-object p0, Lcom/android/camera/CaptureModule;->relightType:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 430
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private getInterpolationSize()Ljava/lang/String;
    .locals 4

    .line 101
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_48M_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "8000x6000"

    return-object p0

    .line 104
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

    .line 105
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    .line 107
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v3, "pref_camera2_20M_back_key"

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v2

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private initCloseModule()V
    .locals 3

    .line 504
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 505
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0c0023

    .line 504
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->view:Landroid/view/View;

    .line 506
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 507
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->view:Landroid/view/View;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->closeModule:Landroid/widget/TextView;

    .line 508
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f12011c

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->closeModule:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/BackBokehModuleProxy$5;

    invoke-direct {v1, p0}, Lcom/android/camera/BackBokehModuleProxy$5;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private parsePictureSize(Ljava/lang/String;)Landroid/util/Size;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 p0, 0x78

    .line 94
    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/4 v0, 0x0

    .line 95
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 p0, p0, 0x1

    .line 96
    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 97
    new-instance p1, Landroid/util/Size;

    invoke-direct {p1, v0, p0}, Landroid/util/Size;-><init>(II)V

    return-object p1
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 316
    invoke-super {p0, p1}, Lcom/android/camera/PhotoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 317
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/BackBokehModuleProxy;->backOrFrontBokenApplySettings(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V

    return-void
.end method

.method public backOrFrontBokenApplySettings(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V
    .locals 4

    const-string v0, "pref_camera2_front_boken_key"

    const/4 v1, 0x0

    const-string v2, "CAM_BackBokeh"

    if-nez p2, :cond_1

    const-string p2, " back backOrFrontBokenApplySettings "

    .line 355
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {p2, v0, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "0"

    .line 359
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applySettingsToCameraDevice value = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    :try_start_0
    sget-object p2, Lcom/android/camera/CaptureModule;->mVsdofKey:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    filled-new-array {v0}, [I

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 362
    sget-object p2, Lcom/android/camera/CaptureModule;->mDofLevel:Landroid/hardware/camera2/CaptureRequest$Key;

    new-array v0, v0, [I

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    aput p0, v0, v1

    invoke-virtual {p1, p2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception p0

    .line 364
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto/16 :goto_1

    .line 366
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p2

    if-eqz p2, :cond_8

    const-string p2, "  front backOrFrontBokenApplySettings  "

    .line 367
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {p2, v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "front_boken = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    sget-object v0, Lcom/android/camera/CaptureModule;->frontBoken:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, v0}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 373
    sget-object v0, Lcom/android/camera/CaptureModule;->frontBoken:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 376
    :cond_2
    :try_start_1
    sget-object p2, Lcom/android/camera/CaptureModule;->PicAutoEnable:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, p2}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 377
    sget-object p2, Lcom/android/camera/CaptureModule;->PicAutoEnable:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 380
    :cond_3
    iget-object p2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f05000f

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 381
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    const-string v0, "pref_camera2_bokeh_beauty_key"

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {p2, v0, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 382
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    const-string v0, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {p2, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p0, :cond_4

    const-string p0, "6"

    :cond_4
    if-eqz p2, :cond_7

    const-string v0, "auto"

    .line 386
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p0, 0x6

    goto :goto_0

    :cond_5
    const-string v0, "manual"

    .line 388
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 389
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_6
    move p0, v1

    .line 393
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "front_boken beautyValue = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    sget-object p2, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1, p2}, Lcom/android/camera/util/VendorTagUtil;->isSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 395
    sget-object p2, Lcom/android/camera/CaptureModule;->fbBeauty:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 399
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "front_boken beautyEnable = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 404
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_8
    :goto_1
    return-void
.end method

.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 322
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 323
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/camera/BackBokehModuleProxy;->backOrFrontClearSettings(Landroid/hardware/camera2/CaptureRequest$Builder;Z)V

    return-void
.end method

.method public getCameraID()I
    .locals 2

    .line 84
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 85
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCameraID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_BackBokeh"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 89
    :cond_0
    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    return p0
.end method

.method public getGLSurfaceThumbBitmap()Ljava/lang/Object;
    .locals 0

    .line 607
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->mSingleBlurRender:Lcom/android/camera/singleblur/SingleBlurRender;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 608
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/singleblur/SingleBlurRender;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 6

    .line 117
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 118
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    const-string v2, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f120664

    if-nez v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    iget v4, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v3, v2, v0, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 123
    :cond_0
    iget v2, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getBackBokehCameraId()I

    move-result v3

    const v4, 0x7f120665

    const v5, 0x7f120663

    if-ne v2, v3, :cond_3

    .line 124
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "1280x960"

    goto :goto_0

    .line 126
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "1280x720"

    goto :goto_0

    .line 128
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "1600x720"

    goto :goto_0

    .line 131
    :cond_3
    iget v2, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v3

    if-ne v2, v3, :cond_6

    .line 132
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "1440x1080"

    goto :goto_0

    .line 134
    :cond_4
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "1600x900"

    goto :goto_0

    .line 136
    :cond_5
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "1920x864"

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    .line 140
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPreviewSize mCameraId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "; ratio = "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "; previewSize = "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_BackBokeh"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public getSlideBeans()Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation

    .line 624
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 625
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    if-eqz v0, :cond_1

    .line 626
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

    .line 627
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 629
    :cond_1
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    if-eqz v0, :cond_2

    .line 630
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

    .line 631
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 634
    :cond_2
    iget v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 635
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getFaceBeautySlideBean()Lcom/android/camera/ui/SlideBean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 637
    :cond_3
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSlideBeans()Ljava/util/List;
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getSlideBeans()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public init()V
    .locals 0

    .line 145
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 272
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 273
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 274
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 275
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 276
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 277
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 7

    const-string v0, "CAM_BackBokeh"

    const-string v1, "initPrivateUI"

    .line 184
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 189
    :cond_0
    sget-object v0, Lcom/android/camera/ui/tabedit/SharedPreferencesKeys;->KEY_CAM_EDIT_SORT:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/android/camera/ui/tabedit/SharedPreferencesUtil;->getData(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 190
    invoke-static {v0}, Lcom/android/camera/ui/tabedit/ModeCreate;->convertCamEditSort(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move v3, v1

    .line 191
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    if-nez v3, :cond_1

    .line 193
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 194
    iget-object v6, p0, Lcom/android/camera/BackBokehModuleProxy;->firstLines:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 198
    :cond_2
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->firstLines:Ljava/util/List;

    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 199
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_3

    .line 202
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 203
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->initNewUI()V

    goto :goto_3

    .line 205
    :cond_4
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/android/camera/BackBokehModuleProxy$1;

    invoke-direct {v3, p0}, Lcom/android/camera/BackBokehModuleProxy$1;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    .line 187
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 215
    :goto_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontBokehSupported()Z

    move-result v0

    if-nez v0, :cond_7

    .line 216
    :cond_6
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontBokehSupported()Z

    move-result v0

    if-nez v0, :cond_8

    .line 217
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 219
    :cond_8
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 221
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 223
    new-instance v3, Lcom/android/camera/ui/TimeSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v4}, Lcom/android/camera/ui/TimeSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    .line 224
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    new-instance v3, Lcom/android/camera/ui/RatioSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v4, v1}, Lcom/android/camera/ui/RatioSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->ratioIcon:Lcom/android/camera/ui/RatioSwitcher;

    .line 227
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v3, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 231
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 233
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->initSelectItem()V

    .line 234
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setInforDetailIconVisible(Z)V

    .line 235
    new-instance v0, Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object v3, p0, Lcom/android/camera/BackBokehModuleProxy;->listKeyLightEffect:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/BackBokehModuleProxy;->listKey:Ljava/util/List;

    iget-object v5, p0, Lcom/android/camera/BackBokehModuleProxy;->markValue:[Ljava/lang/String;

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/android/camera/ui/SeekBarControlUI;-><init>(Lcom/android/camera/CameraActivity;Ljava/util/List;Ljava/util/List;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    .line 236
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_bokeh_beauty_key"

    iget v3, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->defaultValue:Ljava/lang/String;

    if-nez v0, :cond_9

    const-string v0, "6"

    .line 237
    iput-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->defaultValue:Ljava/lang/String;

    .line 238
    :cond_9
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/BackBokehModuleProxy$2;

    invoke-direct {v2, p0}, Lcom/android/camera/BackBokehModuleProxy$2;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 264
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    return-void
.end method

.method protected initSelectItem()V
    .locals 3

    .line 613
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->listKeyLightEffect:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 614
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 616
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05000f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 617
    new-instance v0, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1208d8

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_bokeh_beauty_key"

    invoke-direct {v0, v2, v1}, Lcom/android/camera/ui/SelectorItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->listKey:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected initSupportedSettings()V
    .locals 14

    const-string v0, "CAM_BackBokeh"

    const-string v1, "initSupportedSettings"

    .line 282
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 284
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 285
    new-instance v1, Lcom/android/camera/settings/flash/Flash;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v0}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/hdr/HDR;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v0}, Lcom/android/camera/settings/hdr/HDR;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v0}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v4, Lcom/android/camera/settings/focus/Focus;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v4, v0}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v5, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v0}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v6, Lcom/android/camera/settings/aidetect/AIDetect;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v6, v0}, Lcom/android/camera/settings/aidetect/AIDetect;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v7, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v7, v0}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v8, Lcom/android/camera/settings/extrafeature/ExtraFeature;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v8, v0}, Lcom/android/camera/settings/extrafeature/ExtraFeature;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v9, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v9, v0}, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v10, Lcom/android/camera/settings/volumekey/VolumeKey;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v10, v0}, Lcom/android/camera/settings/volumekey/VolumeKey;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v11, Lcom/android/camera/settings/watermark/WaterMark;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v11, v0}, Lcom/android/camera/settings/watermark/WaterMark;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v12, Lcom/android/camera/settings/aidetect/AIDetect;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v12, v0}, Lcom/android/camera/settings/aidetect/AIDetect;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v13, Lcom/android/camera/settings/wideangle/WideAngle;

    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v0}, Lcom/android/camera/settings/wideangle/WideAngle;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array/range {v1 .. v13}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    goto :goto_0

    .line 292
    :cond_0
    new-instance v0, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/focus/Focus;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v3}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array {v0, v1, v2}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    :goto_0
    const/4 v0, 0x0

    .line 296
    :goto_1
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 297
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 5

    .line 452
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_BackBokeh"

    const-string v0, "setting icon is null"

    .line 453
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 456
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 457
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_d

    .line 458
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_2

    .line 459
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 461
    :cond_2
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 462
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 464
    :cond_3
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 467
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 470
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v0, :cond_4

    .line 471
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 473
    :cond_4
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 474
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 476
    :cond_5
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_picturesize_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 477
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 479
    :cond_6
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 480
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_7

    if-nez v0, :cond_7

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 482
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_a

    .line 483
    :cond_7
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 485
    :cond_8
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 486
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_9

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 488
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_a

    .line 489
    :cond_9
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 492
    :cond_a
    :goto_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 493
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_b

    if-eqz v0, :cond_b

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 495
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_c

    .line 496
    :cond_b
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 500
    :cond_d
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "CAM_BackBokeh"

    const-string v1, "onPause"

    .line 522
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onPause()V

    .line 524
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    :cond_0
    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 2

    .line 549
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_beauty_skin_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 551
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget v1, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 552
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {v1}, Lcom/android/camera/ui/SeekBarControlUI;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 553
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy;->mControlUI:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBar()Landroid/widget/SeekBar;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public postInit()V
    .locals 0

    .line 79
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->postInit()V

    return-void
.end method

.method public removeGLContainer()V
    .locals 2

    .line 560
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 561
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->removePreviewCallback()V

    .line 562
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->setGLPreviewSurfaceTexture(Landroid/graphics/SurfaceTexture;)V

    .line 563
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy;->mSingleBlurRender:Lcom/android/camera/singleblur/SingleBlurRender;

    if-eqz v0, :cond_1

    .line 564
    invoke-virtual {v0}, Lcom/android/camera/singleblur/SingleBlurRender;->destory()V

    .line 565
    iput-object v1, p0, Lcom/android/camera/BackBokehModuleProxy;->mSingleBlurRender:Lcom/android/camera/singleblur/SingleBlurRender;

    .line 567
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/BackBokehModuleProxy$7;

    invoke-direct {v1, p0}, Lcom/android/camera/BackBokehModuleProxy$7;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 2

    .line 303
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 304
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontBokehSupported()Z

    move-result v0

    if-nez v0, :cond_1

    .line 305
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isFrontBokehSupported()Z

    move-result v0

    if-nez v0, :cond_2

    .line 306
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    :cond_2
    return-void
.end method

.method public setFaceBeautyBtnVisible(Z)V
    .locals 2

    .line 436
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/BackBokehModuleProxy$4;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/BackBokehModuleProxy$4;-><init>(Lcom/android/camera/BackBokehModuleProxy;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public switchCamera(Ljava/lang/String;)V
    .locals 5

    const-string v0, "CAM_BackBokeh"

    const-string v1, "switchCamera"

    .line 328
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    .line 330
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 331
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isBackBokehSupported()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "pref_camera2_id_key"

    if-nez v1, :cond_0

    .line 332
    iput v2, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 333
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v3, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 335
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v3, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 337
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->unInit()V

    .line 338
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->clearPrivateUI()V

    .line 339
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_1

    .line 340
    iput-boolean v2, p0, Lcom/android/camera/BackBokehModuleProxy;->isSwitchCamera:Z

    .line 342
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/BackBokehModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/BackBokehModuleProxy$3;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 349
    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    return-void
.end method

.method public unInit()V
    .locals 3

    .line 530
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    const-string v0, "CAM_BackBokeh"

    const-string v1, "unInit"

    .line 531
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->removeGLContainer()V

    .line 533
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_relight_type"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 534
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setInforDetailIconVisible(Z)V

    .line 536
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/BackBokehModuleProxy$6;

    invoke-direct {v2, p0}, Lcom/android/camera/BackBokehModuleProxy$6;-><init>(Lcom/android/camera/BackBokehModuleProxy;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 543
    iput-boolean v1, p0, Lcom/android/camera/BackBokehModuleProxy;->isSwitchCamera:Z

    return-void
.end method
