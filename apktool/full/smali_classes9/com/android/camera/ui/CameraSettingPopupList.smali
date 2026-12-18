.class public Lcom/android/camera/ui/CameraSettingPopupList;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "CameraSettingPopupList.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/android/camera/ui/SettingAdapter$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/CameraSettingPopupList$Listener;,
        Lcom/android/camera/ui/CameraSettingPopupList$PopShowListener;
    }
.end annotation


# static fields
.field private static final CLEAR_INK_PANEL:I = 0x1

.field private static final INVALID_ICON_INDEX:I = 0x0

.field private static final INVALID_ROW_INDEX:I = -0x1

.field public static final MAX_TEXT_COUNT:I = 0x4

.field private static final SEQUENCE_CANNOT_BE_REMOVED:I = 0x2

.field private static final SEQUENCE_CAN_BE_REMOVED:I = 0x1

.field private static final SWITCHER_POPUP_ANIM_DURATION:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "CAM_CameraSettingPopupList"

.field private static adapter:Lcom/android/camera/ui/SettingAdapter;


# instance fields
.field private mArrayIcons:[I

.field private mArrayKey:[Ljava/lang/String;

.field private mArrayWhichRow:[I

.field private mCloseView:Landroid/widget/ImageView;

.field private mContext:Landroid/content/Context;

.field private mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field private mListener:Lcom/android/camera/ui/CameraSettingPopupList$Listener;

.field private mParent:Landroid/view/View;

.field private mPopShowListener:Lcom/android/camera/ui/CameraSettingPopupList$PopShowListener;

.field private mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

.field private mPreferenceLen:I

.field private mScrollList:Landroid/widget/ScrollView;

.field private mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

.field private mSettingPopup:Landroid/view/View;

.field private mSettingsManager:Lcom/android/camera/SettingsManager;

.field private mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

.field public mShowingPopup:Z

.field private mTopOffset:I

.field private mTranslationX:F

.field private mTranslationY:F

.field private mVideoCloseView:Lcom/android/camera/ui/RotateImageView;

.field private mVideoRestoreView:Lcom/android/camera/ui/RotateImageView;

.field private setting_content:Landroid/widget/LinearLayout;

.field private setting_parent:Landroid/widget/LinearLayout;

.field private settingsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/Settings;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 97
    iput p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTranslationX:F

    .line 98
    iput p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTranslationY:F

    .line 120
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->settingsList:Ljava/util/List;

    const/4 p2, 0x0

    .line 123
    iput p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    .line 126
    iput p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTopOffset:I

    .line 137
    invoke-direct {p0, p1}, Lcom/android/camera/ui/CameraSettingPopupList;->init(Landroid/content/Context;)V

    .line 138
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;[I[I)V
    .locals 1

    .line 129
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTranslationX:F

    .line 98
    iput v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTranslationY:F

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->settingsList:Ljava/util/List;

    const/4 v0, 0x0

    .line 123
    iput v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    .line 126
    iput v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTopOffset:I

    .line 130
    invoke-direct {p0, p1}, Lcom/android/camera/ui/CameraSettingPopupList;->init(Landroid/content/Context;)V

    .line 131
    invoke-direct {p0, p2, p3, p4}, Lcom/android/camera/ui/CameraSettingPopupList;->initProperties([Ljava/lang/String;[I[I)V

    .line 132
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/view/View;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingPopup:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/CameraSettingPopupList;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingPopup:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/widget/LinearLayout;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$102(Lcom/android/camera/ui/CameraSettingPopupList;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/camera/ui/CameraSettingPopupList;)Landroid/view/View;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    return-object p0
.end method

.method private getSwitchPreferenseStatus(Lcom/android/camera/ListPreference;)I
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 602
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v0, "on"

    .line 603
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x1

    :cond_1
    return p0
.end method

.method private hasLoationPermission()Z
    .locals 1

    .line 574
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private hidePopup()V
    .locals 2

    const/4 v0, 0x0

    .line 432
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 433
    iput-boolean v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mShowingPopup:Z

    const/4 v0, 0x1

    .line 434
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 435
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result p0

    if-nez p0, :cond_0

    .line 436
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 437
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_ruler_view_key"

    const-string v1, "off"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 438
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_quick_zoom_key"

    const-string v1, "on"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    const-string v0, "CAM_CameraSettingPopupList"

    const-string v1, "[SettingPopup]camerasetting init"

    .line 146
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07018e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mTopOffset:I

    .line 148
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const p1, 0x7f08038d

    .line 150
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method

.method private initHideAnimatorListener()V
    .locals 1

    .line 494
    new-instance v0, Lcom/android/camera/ui/CameraSettingPopupList$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList$2;-><init>(Lcom/android/camera/ui/CameraSettingPopupList;)V

    iput-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mHideAnimationListener:Landroid/animation/Animator$AnimatorListener;

    return-void
.end method

.method private initProperties([Ljava/lang/String;[I[I)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayKey:[Ljava/lang/String;

    .line 157
    array-length p1, p1

    iput p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    .line 158
    iput-object p2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayWhichRow:[I

    .line 159
    iput-object p3, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayIcons:[I

    return-void
.end method

.method private initShowAnimatorListener()V
    .locals 1

    .line 481
    new-instance v0, Lcom/android/camera/ui/CameraSettingPopupList$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/CameraSettingPopupList$1;-><init>(Lcom/android/camera/ui/CameraSettingPopupList;)V

    iput-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mShowAnimationListener:Landroid/animation/Animator$AnimatorListener;

    return-void
.end method

.method private isListPreference(Lcom/android/camera/ListPreference;)Z
    .locals 2

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 617
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object p1

    .line 618
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "on"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const-string v0, "off"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method private isRemoveSettingItem(Lcom/android/camera/ListPreference;)Z
    .locals 3

    .line 331
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_scene_recognition_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 332
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f05004a

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "pref_camera2_restore_setting_key"

    .line 335
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 336
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportRestoreSettings()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const-string v0, "pref_camera2_watermark_key"

    .line 339
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 340
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050086

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    const-string v0, "pref_camera2_time_watermark_key"

    .line 343
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 344
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportTimeWaterMark()Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    :cond_3
    const-string v0, "pref_camera2_auto_night_scene_key"

    .line 347
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 348
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050053

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_4

    return v1

    :cond_4
    const-string v0, "pref_camera2_selfiemirror_key"

    .line 351
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 352
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050065

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_5

    return v1

    .line 355
    :cond_5
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValueIndex(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_6

    const-string v0, "pref_camera2_hfr_key"

    .line 356
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[SettingPopup]isRemoveSettingItem this PrefereceKey = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; default prefIndex is illegal then set default : "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_CameraSettingPopupList"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_video_quality_key"

    invoke-virtual {p0, p1, v1}, Lcom/android/camera/SettingsManager;->setValueIndex(Ljava/lang/String;I)V

    return v1

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private needSetUnClickable(Ljava/lang/String;)Z
    .locals 4

    const-string v0, "pref_camera2_48M_key"

    .line 364
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const v3, 0x3faaaaab

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/camera/IModuleProxy;->isSettingItemShow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 365
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->parsePictureSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 367
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-nez v0, :cond_1

    cmpl-float v0, v1, v3

    if-eqz v0, :cond_1

    return v2

    :cond_0
    const-string v0, "pref_camera2_20M_back_key"

    .line 370
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/camera/IModuleProxy;->isSettingItemShow(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 371
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->parsePictureSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v0

    .line 372
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 373
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-nez v0, :cond_1

    cmpl-float v0, v1, v3

    if-eqz v0, :cond_1

    return v2

    :cond_1
    const-string v0, "pref_camera2_20M_front_key"

    .line 377
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/android/camera/IModuleProxy;->isSettingItemShow(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 378
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getPreviewSize()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->parsePictureSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object p1

    .line 379
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 380
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-nez p0, :cond_2

    cmpl-float p0, v0, v3

    if-eqz p0, :cond_2

    return v2

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static parseBoolSafely(Ljava/lang/String;Z)Z
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 589
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private static parseIntSafely(Ljava/lang/String;I)I
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 581
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private setHFRDefalutIndexWhenErr(Lcom/android/camera/ListPreference;)I
    .locals 2

    const-string v0, "pref_camera2_video_quality_key"

    .line 280
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 283
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SettingPopup]setHFRDefalutIndexWhenErr error CurrentModuleProxyIndex is : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_CameraSettingPopupList"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method private setParasToItem([Lcom/android/camera/ui/Settings;IZLcom/android/camera/ui/MutualContainerStruct;Z)[Lcom/android/camera/ui/Settings;
    .locals 3

    .line 310
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayWhichRow:[I

    aget v0, v0, p2

    .line 311
    aget-object v1, p1, v0

    invoke-virtual {p4}, Lcom/android/camera/ui/MutualContainerStruct;->getDefaultList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/Settings;->setPreferenceDefault(Ljava/util/ArrayList;)V

    .line 312
    aget-object v1, p1, v0

    invoke-virtual {p4}, Lcom/android/camera/ui/MutualContainerStruct;->getCurrentPref()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/Settings;->setCurrentPreference(Ljava/util/ArrayList;)V

    .line 313
    aget-object v1, p1, v0

    invoke-virtual {p4}, Lcom/android/camera/ui/MutualContainerStruct;->getText()[Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/android/camera/ui/Settings;->setSetting([Ljava/lang/String;)V

    .line 314
    aget-object p4, p1, v0

    invoke-virtual {p4, p3}, Lcom/android/camera/ui/Settings;->setMutual(Z)V

    .line 315
    aget-object p3, p1, v0

    invoke-virtual {p3, p5}, Lcom/android/camera/ui/Settings;->setClickable(Z)V

    .line 316
    aget-object p3, p1, v0

    invoke-virtual {p3}, Lcom/android/camera/ui/Settings;->getIsRemoved()I

    move-result p3

    const/4 p4, 0x2

    if-eq p3, p4, :cond_0

    .line 317
    aget-object p3, p1, v0

    invoke-virtual {p3, p4}, Lcom/android/camera/ui/Settings;->setIsRemoved(I)V

    .line 319
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayIcons:[I

    aget p0, p0, p2

    if-eqz p0, :cond_1

    .line 320
    aget-object p2, p1, v0

    invoke-virtual {p2, p0}, Lcom/android/camera/ui/Settings;->setImageId(I)V

    :cond_1
    return-object p1
.end method

.method private setPreviewDefalutIndexWhenErr(I)I
    .locals 2

    .line 0
    const/4 p0, 0x2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    move p0, v1

    goto :goto_0

    :cond_1
    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x3

    :goto_0
    return p0
.end method

.method private setSettingItemsToList([Lcom/android/camera/ui/Settings;)V
    .locals 3

    const/4 v0, 0x0

    .line 393
    :goto_0
    iget v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    if-ge v0, v1, :cond_2

    .line 394
    aget-object v1, p1, v0

    if-nez v1, :cond_0

    goto :goto_1

    .line 397
    :cond_0
    invoke-virtual {v1}, Lcom/android/camera/ui/Settings;->getIsRemoved()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 400
    :cond_1
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->settingsList:Ljava/util/List;

    aget-object v2, p1, v0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private settingsShow()V
    .locals 14

    const-string v0, "[SettingPopup][initSettingsUI()]===>"

    const-string v1, "CAM_CameraSettingPopupList"

    .line 235
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_quick_zoom_key"

    const-string v3, "off"

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 237
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_ruler_view_key"

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 239
    new-instance v0, Lcom/android/camera/ui/SettingMutualContainer;

    iget-object v2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayWhichRow:[I

    invoke-direct {v0, v2}, Lcom/android/camera/ui/SettingMutualContainer;-><init>([I)V

    .line 240
    iget v2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    new-array v2, v2, [Lcom/android/camera/ui/Settings;

    .line 241
    iget-object v3, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {v3}, Lcom/android/camera/SettingsManager;->getPreferenceGroup()Lcom/android/camera/PreferenceGroup;

    move-result-object v3

    iput-object v3, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const/4 v3, 0x0

    move-object v5, v2

    move v2, v3

    .line 242
    :goto_0
    iget v4, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceLen:I

    if-ge v2, v4, :cond_9

    .line 243
    iget-object v4, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayWhichRow:[I

    aget v4, v4, v2

    const/4 v6, -0x1

    if-ne v4, v6, :cond_0

    goto/16 :goto_3

    .line 245
    :cond_0
    iget-object v6, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    iget-object v7, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayKey:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v6, v7}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v6

    if-nez v6, :cond_1

    goto/16 :goto_3

    .line 247
    :cond_1
    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/android/camera/ui/CameraSettingPopupList;->needSetUnClickable(Ljava/lang/String;)Z

    move-result v9

    .line 248
    aget-object v7, v5, v4

    if-nez v7, :cond_2

    new-instance v7, Lcom/android/camera/ui/Settings;

    invoke-direct {v7}, Lcom/android/camera/ui/Settings;-><init>()V

    aput-object v7, v5, v4

    .line 249
    :cond_2
    invoke-direct {p0, v6}, Lcom/android/camera/ui/CameraSettingPopupList;->isRemoveSettingItem(Lcom/android/camera/ListPreference;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_3

    .line 250
    aget-object v6, v5, v4

    invoke-virtual {v6}, Lcom/android/camera/ui/Settings;->getIsRemoved()I

    move-result v6

    const/4 v7, 0x2

    if-eq v6, v7, :cond_8

    .line 251
    aget-object v4, v5, v4

    invoke-virtual {v4, v8}, Lcom/android/camera/ui/Settings;->setIsRemoved(I)V

    goto/16 :goto_3

    .line 255
    :cond_3
    invoke-direct {p0, v6}, Lcom/android/camera/ui/CameraSettingPopupList;->isListPreference(Lcom/android/camera/ListPreference;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 256
    iget-object v7, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/android/camera/SettingsManager;->getValueIndex(Ljava/lang/String;)I

    move-result v7

    const/4 v10, 0x3

    const-string v11, "; default prefIndex is illegal : "

    const-string v12, "[SettingPopup]error this PrefereceKey = "

    if-le v7, v10, :cond_4

    .line 258
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v7, v3

    goto :goto_1

    :cond_4
    if-gez v7, :cond_6

    .line 261
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v10

    check-cast v10, Lcom/android/camera/CameraActivity;

    invoke-virtual {v10}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/camera/CaptureUI;->getCurrentPreviewRatio()I

    move-result v10

    .line 262
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ";currentPreviewRatio = "

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    invoke-direct {p0, v6}, Lcom/android/camera/ui/CameraSettingPopupList;->setHFRDefalutIndexWhenErr(Lcom/android/camera/ListPreference;)I

    move-result v7

    const-string v11, "pref_camera2_picturesize_key"

    .line 264
    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-direct {p0, v10}, Lcom/android/camera/ui/CameraSettingPopupList;->setPreviewDefalutIndexWhenErr(I)I

    move-result v7

    .line 265
    :cond_5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[SettingPopup]error prefIndex setted to : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    :cond_6
    :goto_1
    invoke-virtual {v0, v7, v6}, Lcom/android/camera/ui/SettingMutualContainer;->addToOneItem(ILcom/android/camera/ListPreference;)V

    goto :goto_2

    .line 269
    :cond_7
    invoke-direct {p0, v6}, Lcom/android/camera/ui/CameraSettingPopupList;->getSwitchPreferenseStatus(Lcom/android/camera/ListPreference;)I

    move-result v7

    .line 270
    invoke-virtual {v6}, Lcom/android/camera/CameraPreference;->getTitle()Ljava/lang/String;

    move-result-object v10

    .line 269
    invoke-virtual {v0, v7, v6, v4, v10}, Lcom/android/camera/ui/SettingMutualContainer;->addToMutexContainers(ILcom/android/camera/ListPreference;ILjava/lang/String;)V

    .line 272
    :goto_2
    invoke-direct {p0, v6}, Lcom/android/camera/ui/CameraSettingPopupList;->isListPreference(Lcom/android/camera/ListPreference;)Z

    move-result v6

    xor-int/lit8 v7, v6, 0x1

    .line 273
    invoke-virtual {v0, v4}, Lcom/android/camera/ui/SettingMutualContainer;->getSettingStruct(I)Lcom/android/camera/ui/MutualContainerStruct;

    move-result-object v8

    move-object v4, p0

    move v6, v2

    .line 272
    invoke-direct/range {v4 .. v9}, Lcom/android/camera/ui/CameraSettingPopupList;->setParasToItem([Lcom/android/camera/ui/Settings;IZLcom/android/camera/ui/MutualContainerStruct;Z)[Lcom/android/camera/ui/Settings;

    move-result-object v4

    move-object v5, v4

    :cond_8
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 275
    :cond_9
    invoke-direct {p0, v5}, Lcom/android/camera/ui/CameraSettingPopupList;->setSettingItemsToList([Lcom/android/camera/ui/Settings;)V

    return-void
.end method


# virtual methods
.method public closePopup()Z
    .locals 1

    .line 471
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    invoke-direct {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->hidePopup()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string p1, "CAM_CameraSettingPopupList"

    const-string v0, "onclick[SettingPopup][onClick()]===>"

    .line 169
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 171
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 172
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRestoreSettingsState()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 173
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    const-class v1, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 175
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->setStartSettingsActivityStatus()V

    .line 176
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    const-string v1, "secure_camera"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 178
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->stopPreview()V

    .line 180
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 215
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 216
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 217
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 218
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 219
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 220
    :cond_1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    if-eqz v0, :cond_2

    .line 221
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRenderOverlay:Lcom/android/camera/ui/RenderOverlay;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 222
    :cond_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_3

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 223
    :cond_3
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    if-eqz p0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_4
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 228
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onListPrefChanged(Lcom/android/camera/ListPreference;I)V
    .locals 3

    .line 527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SettingPopup][onListPrefChanged()]===> key: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";indexChosen = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CameraSettingPopupList"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    if-eqz v0, :cond_2

    .line 529
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/android/camera/SettingsManager;->setValueIndex(Ljava/lang/String;I)V

    .line 530
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_savepath_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    .line 531
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "first_set_save_path"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 533
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_picturesize_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 534
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/camera/SettingsManager;->setPictureSizeForLogicalCam(I)V

    .line 536
    :cond_1
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    const-string v0, "pref_camera2_video_quality_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 537
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/camera/SettingsManager;->setVideoQualityForLogicalCam(I)V

    :cond_2
    const/4 p1, 0x0

    .line 540
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 541
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    return-void
.end method

.method public onSettingMenuSelected(Lcom/android/camera/ListPreference;Ljava/lang/String;)V
    .locals 3

    .line 550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SettingPopup][onSettingMenuSelected()]===> key: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CameraSettingPopupList"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 551
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 552
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    if-eqz v0, :cond_4

    .line 553
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->keyNeedRemainCameraID(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 554
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    .line 555
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    .line 554
    invoke-virtual {v0, p1, p2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto/16 :goto_0

    .line 557
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "location_dialog_show"

    const/4 v2, 0x1

    .line 558
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 559
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera2_recordlocation_key"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isOverseaProduct()Z

    move-result v0

    if-nez v0, :cond_1

    .line 560
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->showAlertLocationDialog()V

    goto :goto_0

    .line 561
    :cond_1
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isOverseaProduct()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->hasLoationPermission()Z

    move-result v0

    if-nez v0, :cond_2

    .line 562
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->requestLocationPermission()V

    goto :goto_0

    .line 563
    :cond_2
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_restore_setting_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 564
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->showRestoreSettingsDialog()V

    goto :goto_0

    .line 566
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingsManager:Lcom/android/camera/SettingsManager;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 570
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 460
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 464
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->closePopup()Z

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public rewriteWhichRow([I)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mArrayWhichRow:[I

    return-void
.end method

.method public setPopShowListener(Lcom/android/camera/ui/CameraSettingPopupList$PopShowListener;)V
    .locals 0

    .line 626
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mPopShowListener:Lcom/android/camera/ui/CameraSettingPopupList$PopShowListener;

    return-void
.end method

.method public setSavepathDrawableAfterSelectedDialogOk()V
    .locals 0

    .line 516
    invoke-virtual {p0}, Lcom/android/camera/ui/CameraSettingPopupList;->showsPopup()Z

    return-void
.end method

.method public setSettingPopupListener(Lcom/android/camera/ui/CameraSettingPopupList$Listener;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mListener:Lcom/android/camera/ui/CameraSettingPopupList$Listener;

    return-void
.end method

.method public settingsListLayoutInit()V
    .locals 5

    .line 408
    new-instance v0, Landroid/view/ViewStub;

    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/ViewStub;-><init>(Landroid/content/Context;)V

    .line 409
    new-instance v1, Lcom/android/camera/ui/SettingAdapter;

    iget-object v2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->settingsList:Ljava/util/List;

    iget-object v3, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v3}, Lcom/android/camera/ui/SettingAdapter;-><init>(Ljava/util/List;Landroid/content/Context;)V

    sput-object v1, Lcom/android/camera/ui/CameraSettingPopupList;->adapter:Lcom/android/camera/ui/SettingAdapter;

    .line 410
    invoke-virtual {v1, p0}, Lcom/android/camera/ui/SettingAdapter;->setSettingChangedListener(Lcom/android/camera/ui/SettingAdapter$Listener;)V

    .line 411
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    const v2, 0x7f0902fd

    .line 412
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 414
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    check-cast v3, Landroid/view/ViewGroup;

    const v4, 0x7f0c00e0

    invoke-virtual {v1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 416
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    .line 419
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mContext:Landroid/content/Context;

    .line 420
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070499

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    .line 419
    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 421
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    const v2, 0x7f0902fe

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/ParallaxListView;

    iput-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

    .line 422
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mParent:Landroid/view/View;

    const v2, 0x7f0902fb

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mCloseView:Landroid/widget/ImageView;

    .line 423
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

    sget-object v2, Lcom/android/camera/ui/CameraSettingPopupList;->adapter:Lcom/android/camera/ui/SettingAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 424
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const-string v4, "#66DDDDDD"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 425
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 426
    iget-object v1, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mScrollListSet:Lcom/android/camera/ui/ParallaxListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 427
    iget-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->setting_parent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingPopup:Landroid/view/View;

    .line 428
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getSettingLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 429
    iget-object p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mSettingPopup:Landroid/view/View;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public showsPopup()Z
    .locals 0

    .line 405
    iget-boolean p0, p0, Lcom/android/camera/ui/CameraSettingPopupList;->mShowingPopup:Z

    return p0
.end method
