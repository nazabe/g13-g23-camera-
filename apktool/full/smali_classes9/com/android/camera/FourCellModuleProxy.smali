.class public Lcom/android/camera/FourCellModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "FourCellModuleProxy.java"


# static fields
.field private static final BACK_DEFAULT_SIZE:Ljava/lang/String; = "8000x6000"

.field private static final FRONT_DEFAULT_SIZE:Ljava/lang/String; = "6528x4896"

.field private static final TAG:Ljava/lang/String; = "CAM_FourCell"


# instance fields
.field private closeModule:Landroid/widget/TextView;

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    .line 40
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/camera/FourCellModuleProxy;->firstLines:Ljava/util/List;

    return-void
.end method

.method private initCloseModuleButton()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 129
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0c005c

    .line 128
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->view:Landroid/view/View;

    .line 130
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 131
    iget-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->view:Landroid/view/View;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->closeModule:Landroid/widget/TextView;

    .line 132
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1208e0

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    iget-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->closeModule:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/FourCellModuleProxy$2;

    invoke-direct {v1, p0}, Lcom/android/camera/FourCellModuleProxy$2;-><init>(Lcom/android/camera/FourCellModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    .line 214
    invoke-super {p0, p1}, Lcom/android/camera/ModuleProxyBase;->clearSettingsFromCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void
.end method

.method public getCameraID()I
    .locals 1

    const/4 v0, 0x0

    .line 161
    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    return v0
.end method

.method public getCloseButtonView()Landroid/widget/TextView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/android/camera/FourCellModuleProxy;->closeModule:Landroid/widget/TextView;

    return-object p0
.end method

.method public getPictureSize()Ljava/lang/String;
    .locals 2

    .line 167
    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->getCameraID()I

    move-result v0

    iput v0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "high resolution getPictureSize mCameraId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/PhotoModuleProxy;->mCameraId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "; pictureSize = "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "8160x6144"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_FourCell"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public getPreviewSize()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "1440x1080"

    return-object p0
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

    .line 271
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    if-eqz v0, :cond_1

    .line 273
    new-instance v0, Lcom/android/camera/ui/SlideBean;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1204c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntries()[Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getEntryValues()[Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getDrawableList()[I

    move-result-object v5

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getCurrentIndex()I

    move-result v6

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getKey()Ljava/lang/String;

    move-result-object v7

    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    invoke-virtual {v1}, Lcom/android/camera/ui/FlashSwitcher;->getNeedCameraId()Z

    move-result v8

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/camera/ui/SlideBean;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;Z)V

    .line 274
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    :cond_1
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    if-eqz v0, :cond_2

    .line 277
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

    .line 278
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 280
    :cond_2
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSlideBeans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSlideBeans()Ljava/util/List;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->getSlideBeans()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public init()V
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->initSupportedSettings()V

    .line 51
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->initSettingList()V

    .line 52
    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->initPrivateUI()V

    .line 64
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    const-string p0, "CAM_FourCell"

    const-string v0, " init "

    .line 65
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 115
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 116
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 117
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 118
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 119
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 6

    const-string v0, "CAM_FourCell"

    const-string v1, " initPrivateUI "

    .line 70
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 72
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    .line 73
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraUI;->clearTopBarContainer()V

    .line 74
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 75
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1, v3}, Lcom/android/camera/CameraActivity;->setControlPanelButtonVisible(Z)V

    .line 76
    new-instance v1, Lcom/android/camera/ui/FlashSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v4, v2}, Lcom/android/camera/ui/FlashSwitcher;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->flashIcon:Lcom/android/camera/ui/FlashSwitcher;

    .line 77
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    new-instance v1, Lcom/android/camera/ui/TimeSwitcher;

    iget-object v4, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v4}, Lcom/android/camera/ui/TimeSwitcher;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->timeIcon:Lcom/android/camera/ui/TimeSwitcher;

    .line 80
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/CameraUI;->fitTopBarMenu(Ljava/util/List;)V

    .line 84
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->updateControlPanel()V

    .line 86
    iget-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/FourCellModuleProxy;->firstLines:Ljava/util/List;

    const/16 v1, 0xe

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 92
    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->initNewUI()V

    goto :goto_0

    .line 94
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/android/camera/FourCellModuleProxy$1;

    invoke-direct {v1, p0}, Lcom/android/camera/FourCellModuleProxy$1;-><init>(Lcom/android/camera/FourCellModuleProxy;)V

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 104
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureUI;->setInforDetailIconVisible(Z)V

    .line 105
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 106
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureUI;->setShutterButtonVisible(Z)V

    .line 107
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 108
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getShutterBt()Lcom/android/camera/ShutterButton;

    move-result-object p0

    const v0, 0x7f0800a1

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_3
    return-void
.end method

.method protected initSupportedSettings()V
    .locals 4

    const-string v0, "CAM_FourCell"

    const-string v1, "initSupportedSettings"

    .line 149
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 151
    new-instance v0, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v1, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v1, Lcom/android/camera/settings/flash/Flash;

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v2}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v3, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v3}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array {v0, v1, v2}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 153
    :goto_0
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 154
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 6

    .line 219
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "CAM_FourCell"

    const-string v0, "setting icon is null"

    .line 220
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 223
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 224
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_f

    .line 225
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_picturesize_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 226
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 228
    :cond_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 229
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 231
    :cond_2
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_savepath_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 232
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 234
    :cond_3
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v0, :cond_4

    .line 236
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 238
    :cond_4
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 239
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 241
    :cond_5
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 242
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 243
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 244
    :cond_6
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 246
    :cond_7
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 247
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 248
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_9

    .line 249
    :cond_8
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 252
    :cond_9
    :goto_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 253
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 254
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_b

    .line 255
    :cond_a
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 258
    :cond_b
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f050043

    if-eqz v2, :cond_c

    if-eqz v0, :cond_c

    .line 259
    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 261
    :cond_c
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v5, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 262
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz v0, :cond_e

    iget-object v2, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    .line 263
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_e

    :cond_d
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 266
    :cond_f
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method protected removePrivateUI()V
    .locals 1

    .line 124
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 200
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    .line 201
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 202
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    return-void

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/FourCellModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/FourCellModuleProxy$3;-><init>(Lcom/android/camera/FourCellModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 209
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setInforDetailIconVisible(Z)V

    return-void
.end method
