.class public Lcom/android/camera/FilterPhotoMeisheModuleProxy;
.super Lcom/android/camera/PhotoModuleProxy;
.source "FilterPhotoMeisheModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/FilterPhotoMeisheModuleProxy$MainHandler;,
        Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_MeisheFilterPhoto"


# instance fields
.field private final DEFAULT_PREVIEW_HEIGHT:I

.field private final DEFAULT_PREVIEW_WIDHT:I

.field private final MAIN_IDX_MAX:I

.field private final MAIN_IDX_MIN:I

.field private final PREVIEW_DURATION:I

.field private final SUB_IDX_MAX:I

.field private final SUB_IDX_MIN:I

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mAssetsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/meishecam/data/AssetItem;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentEffectIndex:I

.field private mCurrentEffectuuid:Ljava/lang/String;

.field private mCurrentFilterIdx:I

.field private mDebug:Z

.field private mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

.field private mEffectType:Ljava/lang/String;

.field private mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

.field private mIndex:I

.field private mLastAI:Ljava/lang/String;

.field private mLastFrontBokeh:Ljava/lang/String;

.field private mLastHDR:Ljava/lang/String;

.field private mMainHandler:Landroid/os/Handler;

.field private mNvsEffectsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/meicam/effect/sdk/NvsEffect;",
            ">;"
        }
    .end annotation
.end field

.field private mPaused:Z

.field private mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

.field private mSkipFrameEnableSwitchCamera:I


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 2

    .line 84
    invoke-direct {p0, p1}, Lcom/android/camera/PhotoModuleProxy;-><init>(Lcom/android/camera/CameraActivity;)V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mDebug:Z

    .line 58
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPaused:Z

    .line 61
    new-instance v1, Lcom/android/camera/FilterPhotoMeisheModuleProxy$MainHandler;

    invoke-direct {v1, p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$MainHandler;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V

    iput-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mMainHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    .line 63
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->MAIN_IDX_MAX:I

    .line 64
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->MAIN_IDX_MIN:I

    .line 65
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->SUB_IDX_MAX:I

    .line 66
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->SUB_IDX_MIN:I

    .line 67
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mIndex:I

    const/4 v1, 0x3

    .line 68
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->PREVIEW_DURATION:I

    const/16 v1, 0x3c0

    .line 70
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->DEFAULT_PREVIEW_WIDHT:I

    const/16 v1, 0x2d0

    .line 71
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->DEFAULT_PREVIEW_HEIGHT:I

    const/4 v1, -0x1

    .line 73
    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentFilterIdx:I

    .line 75
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    .line 76
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mNvsEffectsList:Ljava/util/ArrayList;

    const-string v1, ""

    .line 79
    iput-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectuuid:Ljava/lang/String;

    .line 80
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectIndex:I

    .line 81
    iput v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mSkipFrameEnableSwitchCamera:I

    .line 85
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/FilterPhotoMeisheUI;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->setEffectSelected(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Landroid/os/Handler;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mMainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/FilterPhotoMeisheModuleProxy;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectuuid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectIndex:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/meishecam/engine/EffectEngine;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mNvsEffectsList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mIndex:I

    return p0
.end method

.method static synthetic access$802(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)I
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mIndex:I

    return p1
.end method

.method static synthetic access$808(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I
    .locals 2

    .line 54
    iget v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mIndex:I

    return v0
.end method

.method static synthetic access$900(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I
    .locals 0

    .line 54
    iget p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mSkipFrameEnableSwitchCamera:I

    return p0
.end method

.method static synthetic access$908(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)I
    .locals 2

    .line 54
    iget v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mSkipFrameEnableSwitchCamera:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mSkipFrameEnableSwitchCamera:I

    return v0
.end method

.method private addFramePreviewCallback()V
    .locals 3

    const-string v0, "[MEISHE_FILTER_SMALL]_addFramePreviewCallback +"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 314
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    if-nez v0, :cond_0

    .line 316
    new-instance v0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;)V

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    if-eqz v0, :cond_1

    .line 319
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    const/16 v2, 0x23

    invoke-virtual {v0, p0, v2}, Lcom/android/camera/CaptureModule;->addPreviewDataCallback(Lcom/android/camera/CaptureModule$PreviewDataListener;I)V

    :cond_1
    const-string p0, "[MEISHE_FILTER_SMALL]_addFramePreviewCallback -"

    .line 321
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private createSmallPreviewItemEffect()V
    .locals 3

    .line 181
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mNvsEffectsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 182
    :goto_0
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 183
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 184
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v2}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, v2, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->createVideoEffect(Ljava/lang/String;)Lcom/meicam/effect/sdk/NvsEffect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/FilterSelectorItem;->setFilterNvsEffect(Lcom/meicam/effect/sdk/NvsEffect;)V

    .line 185
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mNvsEffectsList:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v2}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v2, v2, Lcom/android/camera/ui/FilterSelectorItem;->filterNvsEffect:Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 187
    :cond_0
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/FilterSelectorItem;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/FilterSelectorItem;->setFilterNvsEffect(Lcom/meicam/effect/sdk/NvsEffect;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 190
    :cond_1
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mNvsEffectsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Lcom/android/camera/meishecam/engine/EffectEngine;->setNvsEffectList(Ljava/util/ArrayList;)V

    return-void
.end method

.method private initAssetsList()V
    .locals 9

    const-string v0, "filter"

    .line 436
    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    const-string v0, "CAM_MeisheFilterPhoto"

    const-string v1, "[MEISHE_FILTER_COMMON]_initAssetsList + "

    .line 437
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "3A0DB289-238C-4FE4-8FD4-90B6ACFFBCCD.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 439
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "3A0DB289-238C-4FE4-8FD4-90B6ACFFBCCD.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 441
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "3BE59E47-B0C3-43B2-B101-A3337EBABCFD.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 442
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "3BE59E47-B0C3-43B2-B101-A3337EBABCFD.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 444
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "6B51AA79-1F7A-4F03-A731-2652CEBECDDA.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 445
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "6B51AA79-1F7A-4F03-A731-2652CEBECDDA.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 447
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "6E3A0E72-7490-4320-9291-E785EEFBF4F9.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 448
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "6E3A0E72-7490-4320-9291-E785EEFBF4F9.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 450
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "44A4EF26-ADEF-44EB-ACCC-98615F0D2677.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 451
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "44A4EF26-ADEF-44EB-ACCC-98615F0D2677.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 453
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "530A825F-0E62-4459-9767-6B41BB97FE52.4.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 454
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "530A825F-0E62-4459-9767-6B41BB97FE52.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 456
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "895FC6D3-BE26-4523-96CD-66A618B3BF14.2.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 457
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "895FC6D3-BE26-4523-96CD-66A618B3BF14.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 459
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "5051F373-45CC-4FCE-AA7F-1C7B39B66964.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 460
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "5051F373-45CC-4FCE-AA7F-1C7B39B66964.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 462
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "553463AB-6F40-4CAF-B0D8-DB3AD3AA6B24.2.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 463
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "553463AB-6F40-4CAF-B0D8-DB3AD3AA6B24.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 465
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "B57FBDFD-9DC7-45D8-864A-31B8C350031F.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 466
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "B57FBDFD-9DC7-45D8-864A-31B8C350031F.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 468
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "BC04A0A5-72A3-4BFB-AF34-62A2410E5847.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 469
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "BC04A0A5-72A3-4BFB-AF34-62A2410E5847.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 471
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "C8C90F0B-2120-4D1A-A538-F59BA39D8F52.2.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 472
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "C8C90F0B-2120-4D1A-A538-F59BA39D8F52.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 474
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "CBF2D034-3A1E-4FA0-9D0A-96EC2B916F4D.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 475
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "CBF2D034-3A1E-4FA0-9D0A-96EC2B916F4D.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 477
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "D4C889D0-423A-4A3D-A141-7BA74063AE35.1.videofx"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 478
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "D4C889D0-423A-4A3D-A141-7BA74063AE35.lic"

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/camera/meishecam/utils/FileUtils;->copyFileIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 481
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 483
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 485
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 486
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 488
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 490
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 491
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".videofx"

    .line 494
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 495
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v8, "."

    invoke-virtual {v5, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v7, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 496
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".lic"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 498
    iget-object v8, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v8, v6, v7, v3}, Lcom/android/camera/meishecam/engine/EffectEngine;->installAssetPackage(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 499
    new-instance v7, Lcom/android/camera/meishecam/data/NvAsset;

    invoke-direct {v7}, Lcom/android/camera/meishecam/data/NvAsset;-><init>()V

    .line 500
    iput-object v5, v7, Lcom/android/camera/meishecam/data/NvAsset;->uuid:Ljava/lang/String;

    .line 503
    new-instance v5, Lcom/android/camera/meishecam/data/AssetItem;

    invoke-direct {v5}, Lcom/android/camera/meishecam/data/AssetItem;-><init>()V

    .line 504
    invoke-virtual {v5, v7}, Lcom/android/camera/meishecam/data/AssetItem;->setAsset(Lcom/android/camera/meishecam/data/NvAsset;)V

    .line 505
    invoke-virtual {v5, v6}, Lcom/android/camera/meishecam/data/AssetItem;->setPackageId(Ljava/lang/String;)V

    const/4 v6, 0x2

    .line 506
    invoke-virtual {v5, v6}, Lcom/android/camera/meishecam/data/AssetItem;->setAssetMode(I)V

    .line 507
    iget-object v6, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initFilterPhotoUI()V
    .locals 3

    const-string v0, "[MEISHE_FILTER_COMMON]_initFilterPhotoUI() +"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 306
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    new-instance v0, Lcom/android/camera/FilterPhotoMeisheUI;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v2}, Lcom/android/camera/FilterPhotoMeisheUI;-><init>(Lcom/android/camera/CameraActivity;)V

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    .line 308
    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->init()V

    .line 309
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->initAssetsList()V

    const-string p0, "[MEISHE_FILTER_COMMON]_initFilterPhotoUI() -"

    .line 310
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removeFramePreviewCallback()V
    .locals 1

    .line 368
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->removePreviewCallback()V

    const/4 v0, 0x0

    .line 369
    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPreviewDataListener:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    return-void
.end method

.method private resetMutexKey()V
    .locals 2

    .line 176
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_scene_recognition_last_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 177
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_scene_recognition_key"

    invoke-virtual {v0, v1, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private setEffectSelected(I)V
    .locals 3

    .line 514
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v0, v0, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->createVideoEffect(Ljava/lang/String;)Lcom/meicam/effect/sdk/NvsEffect;

    move-result-object v0

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_PREVIEW]_setEffectSelected effectPtr = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "   effectindex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_MeisheFilterPhoto"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0, v2}, Lcom/android/camera/meishecam/engine/EffectEngine;->setEffectIntensity(Lcom/meicam/effect/sdk/NvsEffect;F)V

    .line 517
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->getFilterItemList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object p1, p1, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/camera/FilterPhotoMeisheUI;->setNvEffectSelected(Ljava/lang/String;Lcom/meicam/effect/sdk/NvsEffect;I)V

    return-void
.end method


# virtual methods
.method public applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    const-string v0, "applySettingsToCameraDevice +"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 225
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-super {p0, p1}, Lcom/android/camera/PhotoModuleProxy;->applySettingsToCameraDevice(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    const-string p0, "applySettingsToCameraDevice -"

    .line 230
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public createVideoEffect(Ljava/lang/String;)Lcom/meicam/effect/sdk/NvsEffect;
    .locals 7

    .line 530
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/16 v3, 0x78

    .line 532
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 533
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/2addr v3, v2

    .line 534
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v4, :cond_0

    if-eqz v0, :cond_0

    .line 536
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 537
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v3, 0x3c0

    const/16 v0, 0x2d0

    :goto_0
    int-to-float v3, v3

    int-to-float v0, v0

    div-float/2addr v3, v0

    .line 541
    invoke-static {v3}, Lcom/android/camera/util/CameraUtil;->determineRatio(F)I

    move-result v0

    const v4, 0x400b851f    # 2.18f

    cmpl-float v4, v3, v4

    const/4 v5, 0x6

    if-lez v4, :cond_1

    const v4, 0x400f5c29    # 2.24f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v0, v5

    :cond_1
    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v6, 0x4

    if-ne v0, v3, :cond_3

    :cond_2
    move v3, v4

    move v2, v6

    goto :goto_1

    :cond_3
    if-ne v0, v6, :cond_4

    move v3, v2

    goto :goto_1

    :cond_4
    const/16 v3, 0x9

    if-ne v0, v2, :cond_5

    const/16 v2, 0x10

    goto :goto_1

    :cond_5
    const/4 v2, 0x5

    if-ne v0, v2, :cond_6

    move v3, v2

    move v2, v5

    goto :goto_1

    :cond_6
    if-ne v0, v5, :cond_2

    const/16 v2, 0x14

    .line 565
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[MEISHE_FILTER_COMMON]_createVideoEffect num = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  den = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "   uuid = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "CAM_MeisheFilterPhoto"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    .line 567
    :goto_2
    iget-object v5, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_8

    .line 569
    iget-object v5, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/camera/meishecam/data/AssetItem;

    invoke-virtual {v5}, Lcom/android/camera/meishecam/data/AssetItem;->getAsset()Lcom/android/camera/meishecam/data/NvAsset;

    move-result-object v5

    iget-object v5, v5, Lcom/android/camera/meishecam/data/NvAsset;->uuid:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 570
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mAssetsList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/meishecam/data/AssetItem;

    invoke-virtual {v0}, Lcom/android/camera/meishecam/data/AssetItem;->getPackageId()Ljava/lang/String;

    move-result-object v0

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 574
    :cond_8
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {p0, p1, v0, v2, v3}, Lcom/android/camera/meishecam/engine/EffectEngine;->createVideoEffect(Ljava/lang/String;Ljava/lang/String;II)Lcom/meicam/effect/sdk/NvsEffect;

    move-result-object p0

    .line 575
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[MEISHE_FILTER_COMMON]_createVideoEffect effectPtr = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public getCurrentFilteruuid()Ljava/lang/String;
    .locals 0

    .line 582
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectuuid:Ljava/lang/String;

    return-object p0
.end method

.method public getFilterCaptureRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;
    .locals 0

    .line 579
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {p0}, Lcom/android/camera/meishecam/engine/EffectEngine;->getCaptureEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    move-result-object p0

    return-object p0
.end method

.method public getGLSurfaceThumbBitmap()Landroid/graphics/Bitmap;
    .locals 8

    .line 591
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->getThumbNoEffectBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 592
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 593
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p0

    const/4 v0, 0x1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne p0, v0, :cond_0

    .line 594
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    const/high16 v2, 0x43870000    # 270.0f

    invoke-virtual {v6, v2, p0, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/high16 p0, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    .line 595
    invoke-virtual {v6, p0, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_0

    .line 597
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v6, v2, p0, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 599
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getGLSurfaceThumbBitmap()Ljava/lang/Object;
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->getGLSurfaceThumbBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public getThumbFromSurfaceWithEffect()Landroid/graphics/Bitmap;
    .locals 0

    .line 585
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->getThumbWithEffect()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public init()V
    .locals 4

    .line 108
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->init()V

    const-string v0, "[MEISHE_FILTER_COMMON]_init +"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 109
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-static {}, Lcom/android/camera/meishecam/engine/EffectEngine;->getInstance()Lcom/android/camera/meishecam/engine/EffectEngine;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2}, Lcom/android/camera/meishecam/engine/EffectEngine;->init(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 111
    invoke-static {}, Lcom/android/camera/meishecam/engine/EffectEngine;->getInstance()Lcom/android/camera/meishecam/engine/EffectEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    .line 113
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_scene_recognition_key"

    const-string v3, "off"

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 115
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->initFilterPhotoUI()V

    .line 116
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->addFramePreviewCallback()V

    .line 117
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 118
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v0, v2}, Lcom/android/camera/FilterPhotoMeisheUI;->setRenderEffectEnable(Z)V

    .line 119
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {v2}, Lcom/android/camera/meishecam/engine/EffectEngine;->getEffectRenderCore()Lcom/meicam/effect/sdk/NvsEffectRenderCore;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/FilterPhotoMeisheUI;->setRenderCore(Lcom/meicam/effect/sdk/NvsEffectRenderCore;)V

    .line 120
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->createSmallPreviewItemEffect()V

    .line 121
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    new-instance v2, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;

    invoke-direct {v2, p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V

    invoke-virtual {v0, v2}, Lcom/android/camera/FilterPhotoMeisheUI;->setEffectSelectListener(Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;)V

    const-string p0, "[MEISHE_FILTER_COMMON]_init -"

    .line 138
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected initSupportedSettings()V
    .locals 13

    const-string v0, "CAM_MeisheFilterPhoto"

    const-string v1, "[MEISHE_FILTER_COMMON]_initSupportedSettings"

    .line 89
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingsList()Ljava/util/List;

    .line 91
    new-instance v1, Lcom/android/camera/settings/flash/Flash;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v0}, Lcom/android/camera/settings/flash/Flash;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v2, Lcom/android/camera/settings/picturesize/PictureSize;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v2, v0}, Lcom/android/camera/settings/picturesize/PictureSize;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v3, Lcom/android/camera/settings/hdr/HDR;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v3, v0}, Lcom/android/camera/settings/hdr/HDR;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v4, Lcom/android/camera/settings/focus/Focus;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v4, v0}, Lcom/android/camera/settings/focus/Focus;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v5, Lcom/android/camera/settings/zoom/Zoom;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v0}, Lcom/android/camera/settings/zoom/Zoom;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v6, Lcom/android/camera/settings/countdown/CountDown;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v6, v0}, Lcom/android/camera/settings/countdown/CountDown;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v7, Lcom/android/camera/settings/extrafeature/ExtraFeature;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v7, v0}, Lcom/android/camera/settings/extrafeature/ExtraFeature;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v8, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v8, v0}, Lcom/android/camera/settings/shuttertrigger/ShutterTrigger;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v9, Lcom/android/camera/settings/volumekey/VolumeKey;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v9, v0}, Lcom/android/camera/settings/volumekey/VolumeKey;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v10, Lcom/android/camera/settings/watermark/WaterMark;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v10, v0}, Lcom/android/camera/settings/watermark/WaterMark;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v11, Lcom/android/camera/settings/wideangle/WideAngle;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v11, v0}, Lcom/android/camera/settings/wideangle/WideAngle;-><init>(Lcom/android/camera/CameraActivity;)V

    new-instance v12, Lcom/android/camera/settings/facebeauty/FaceBeauty;

    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v12, v0}, Lcom/android/camera/settings/facebeauty/FaceBeauty;-><init>(Lcom/android/camera/CameraActivity;)V

    filled-new-array/range {v1 .. v12}, [Lcom/android/camera/ISettings;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    const/4 v0, 0x0

    .line 97
    :goto_0
    iget-object v1, p0, Lcom/android/camera/PhotoModuleProxy;->mSupportedSettings:[Lcom/android/camera/ISettings;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 98
    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/android/camera/ISettings;->init()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public needRemoveSettingItems()V
    .locals 6

    const-string v0, "needRemoveSettingItems"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 235
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-nez v0, :cond_0

    const-string p0, "setting icon is null"

    .line 237
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 240
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x0

    .line 241
    :goto_0
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_f

    .line 242
    aget-object v2, v2, v1

    const-string v3, "pref_camera2_savepath_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 243
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 245
    :cond_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_selfiemirror_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_2

    .line 246
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportQcomSelfieMirror()Z

    move-result v2

    if-nez v2, :cond_3

    .line 247
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    if-nez v2, :cond_3

    .line 248
    :cond_2
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 251
    :cond_3
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_watermark_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f050043

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    .line 252
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 254
    :cond_4
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v5, "pref_camera2_time_watermark_key"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 255
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    .line 256
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-nez v2, :cond_6

    :cond_5
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 258
    :cond_6
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_auto_night_scene_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 259
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 261
    :cond_7
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_scene_recognition_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 262
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 264
    :cond_8
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_48M_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 265
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportSetting48M()Z

    move-result v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_9

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    .line 267
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_c

    .line 268
    :cond_9
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    goto :goto_1

    .line 270
    :cond_a
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_back_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 271
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_b

    if-nez v0, :cond_b

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    .line 273
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_c

    .line 274
    :cond_b
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    .line 277
    :cond_c
    :goto_1
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayKey:[Ljava/lang/String;

    aget-object v2, v2, v1

    const-string v4, "pref_camera2_20M_front_key"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 278
    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f050029

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_d

    if-eqz v0, :cond_d

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    .line 280
    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eqz v2, :cond_e

    .line 281
    :cond_d
    iget-object v2, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    aput v3, v2, v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 285
    :cond_f
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->arrayWhichRow:[I

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList;->rewriteWhichRow([I)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 2

    .line 290
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->modeIcon:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->closePopup()V

    return v1

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 295
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy;->mSettingsIcon:Lcom/android/camera/ui/CameraSettingPopupList;

    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    return v1

    .line 298
    :cond_1
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    if-eqz p0, :cond_2

    .line 299
    invoke-virtual {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->onBackPressed()Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 431
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    if-eqz p0, :cond_0

    .line 432
    invoke-virtual {p0, p1}, Lcom/android/camera/FilterPhotoMeisheUI;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "CAM_MeisheFilterPhoto"

    const-string v1, "[MEISHE_FILTER_COMMON]_moduleProxyonPause"

    .line 213
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->onPause()V

    const/4 v0, 0x1

    .line 215
    iput-boolean v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPaused:Z

    .line 216
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->setFilterNeedStreamConfigure(Z)V

    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "CAM_MeisheFilterPhoto"

    const-string v1, "[MEISHE_FILTER_COMMON]_onResume"

    .line 198
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/FilterPhotoMeisheModuleProxy$3;

    invoke-direct {v1, p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$3;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 204
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->getGLRender()Lcom/android/camera/meishecam/GLRenderer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/meishecam/GLRenderer;->setIsPreviewCoverVisible(Z)V

    .line 205
    iput-boolean v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mPaused:Z

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 7

    .line 327
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "pref_camera2_wide_angle_state_key"

    const-string v2, "pref_camera2_ruler_view_key"

    const-string v3, "pref_camera2_flash_mode_bar_show_key"

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x3

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x2

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v6, v4

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    move v6, v5

    :goto_0
    packed-switch v6, :pswitch_data_0

    goto/16 :goto_2

    .line 331
    :pswitch_0
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    const/16 v0, 0x78

    .line 333
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 334
    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/2addr v0, v4

    .line 335
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_4

    if-eqz p1, :cond_4

    .line 337
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 338
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_4
    const/16 v0, 0x3c0

    const/16 p1, 0x2d0

    .line 341
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_COMMON] onSettingsChanged KEY_PHOTO_ASPECT_RATIO size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " x "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_MeisheFilterPhoto"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getGLRender()Lcom/android/camera/meishecam/GLRenderer;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/android/camera/meishecam/GLRenderer;->setIsSizeChanged(Z)V

    .line 343
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v1}, Lcom/android/camera/FilterPhotoMeisheUI;->getGLRender()Lcom/android/camera/meishecam/GLRenderer;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/android/camera/meishecam/GLRenderer;->setTexSize(II)V

    .line 344
    iget p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectIndex:I

    invoke-direct {p0, p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->setEffectSelected(I)V

    .line 345
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->getGLRender()Lcom/android/camera/meishecam/GLRenderer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/meishecam/GLRenderer;->destroyGlResource()V

    goto :goto_2

    .line 358
    :pswitch_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "on"

    .line 359
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, ""

    const-string v1, "pref_camera2_filter_mode_key"

    if-eqz p1, :cond_5

    .line 360
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentFilterIdx:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v0

    invoke-virtual {p1, v1, p0, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto :goto_2

    .line 362
    :cond_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentFilterIdx:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1, p0, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto :goto_2

    .line 348
    :pswitch_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_2

    .line 351
    :pswitch_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    return-void

    :cond_6
    const-string v0, "show"

    .line 353
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 354
    invoke-virtual {p0}, Lcom/android/camera/PhotoModuleProxy;->hideSettingToast()V

    :cond_7
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x72dadb58 -> :sswitch_3
        -0x486a12a4 -> :sswitch_2
        0x2f2ebfc7 -> :sswitch_1
        0x4d8c83df -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setCapRenderCoreInit(Z)V
    .locals 0

    .line 520
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mEffectEngine:Lcom/android/camera/meishecam/engine/EffectEngine;

    invoke-virtual {p0, p1}, Lcom/android/camera/meishecam/engine/EffectEngine;->setCaptureRenderCoreInit(Z)V

    return-void
.end method

.method public unInit()V
    .locals 4

    const-string v0, "[MEISHE_FILTER_COMMON]_moduleProxyunInit +"

    const-string v1, "CAM_MeisheFilterPhoto"

    .line 147
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/FilterPhotoMeisheUI;->setRenderEffectEnable(Z)V

    .line 149
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->getGLRender()Lcom/android/camera/meishecam/GLRenderer;

    move-result-object v0

    iget v3, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectIndex:I

    invoke-virtual {v0, v3}, Lcom/android/camera/meishecam/GLRenderer;->uninitGLPreview(I)V

    .line 150
    invoke-super {p0}, Lcom/android/camera/PhotoModuleProxy;->unInit()V

    .line 152
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mFilterPhotoMeisheUI:Lcom/android/camera/FilterPhotoMeisheUI;

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->unInit()V

    .line 155
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->removeFramePreviewCallback()V

    .line 156
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->setGLPreviewSurfaceTexture(Landroid/graphics/SurfaceTexture;)V

    .line 157
    invoke-direct {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->resetMutexKey()V

    .line 158
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v3, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;

    invoke-direct {v3, p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;-><init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, ""

    .line 171
    iput-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectuuid:Ljava/lang/String;

    .line 172
    iput v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->mCurrentEffectIndex:I

    const-string p0, "[MEISHE_FILTER_UNINIT]_unInit -"

    .line 173
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
