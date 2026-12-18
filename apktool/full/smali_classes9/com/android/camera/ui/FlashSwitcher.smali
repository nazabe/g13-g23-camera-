.class public Lcom/android/camera/ui/FlashSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "FlashSwitcher.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final BATTERY_VAULE_TO_CLOSE_FLASH:I = 0xf

.field private static final FLASH_DRAW_IDS:[I

.field private static final SWITCHER_POPUP_ANIM_DURATION:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "CAM_FlashSwitcher"

.field private static final TORCH_THREE_DRAW_IDS:[I

.field private static final TORCH_TWO_DRAW_IDS:[I


# instance fields
.field private mCameraId:I

.field private mConainerTop:I

.field private mContext:Landroid/content/Context;

.field private mCurrentIcons:[I

.field private mCurrentIndex:I

.field private mEntries:[Ljava/lang/String;

.field private mEntryValues:[Ljava/lang/String;

.field private mFlashValue:Ljava/lang/String;

.field private mIsChangedFalshStatus:Z

.field private mIsVideoFlash:Z

.field private mItemSize:I

.field private mLinear:Landroid/view/View;

.field private mParent:Landroid/view/View;

.field private mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

.field private mTopOffset:I

.field private mTouchEnabled:Z

.field private mTranslationX:F

.field private mTranslationY:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f08020d

    const v1, 0x7f080208

    const v2, 0x7f080203

    .line 88
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/FlashSwitcher;->FLASH_DRAW_IDS:[I

    const v0, 0x7f080216

    const v1, 0x7f080218

    .line 95
    filled-new-array {v0, v1}, [I

    move-result-object v2

    sput-object v2, Lcom/android/camera/ui/FlashSwitcher;->TORCH_TWO_DRAW_IDS:[I

    const v2, 0x7f080213

    .line 101
    filled-new-array {v2, v1, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/FlashSwitcher;->TORCH_THREE_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Z)V
    .locals 1

    .line 113
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 68
    iput-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mTouchEnabled:Z

    const/4 p2, 0x0

    .line 74
    iput p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mTranslationX:F

    .line 79
    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mTranslationY:F

    .line 81
    iput-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsChangedFalshStatus:Z

    .line 82
    iput p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mTopOffset:I

    .line 83
    iput p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mConainerTop:I

    .line 114
    invoke-virtual {p0, p1, p3}, Lcom/android/camera/ui/FlashSwitcher;->init(Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 108
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mTouchEnabled:Z

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    const/4 v1, 0x0

    .line 78
    iput v1, p0, Lcom/android/camera/ui/FlashSwitcher;->mTranslationX:F

    .line 79
    iput v1, p0, Lcom/android/camera/ui/FlashSwitcher;->mTranslationY:F

    .line 81
    iput-boolean v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsChangedFalshStatus:Z

    .line 82
    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mTopOffset:I

    .line 83
    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mConainerTop:I

    .line 109
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/FlashSwitcher;->init(Landroid/content/Context;Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/FlashSwitcher;)Landroid/content/Context;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private getColorDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 374
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 375
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    const v0, 0x7f0602f2

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    .line 376
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p0, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 377
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-object p1
.end method

.method private getIndexFromValue(Ljava/lang/String;)I
    .locals 2

    const-string v0, "off"

    .line 211
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 212
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length p0, p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_0

    :cond_1
    const-string p0, "auto"

    .line 213
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const-string p0, "on"

    .line 215
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "torch"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v1, 0x1

    .line 218
    :cond_4
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "flash value = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_FlashSwitcher"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 5

    const-string v0, "off"

    const/4 v1, 0x2

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v3, p1, :cond_1

    .line 226
    iget-object v4, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length v4, v4

    if-ne v2, v4, :cond_1

    const-string v0, "on"

    goto :goto_0

    :cond_1
    if-ne v3, p1, :cond_2

    .line 228
    iget-object v3, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length v3, v3

    if-ne v1, v3, :cond_2

    const-string v0, "torch"

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    .line 230
    iget-object v3, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length v3, v3

    if-ne v1, v3, :cond_3

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    .line 232
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length p0, p0

    if-ne v2, p0, :cond_4

    const-string v0, "auto"

    .line 235
    :cond_4
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "flash index = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_FlashSwitcher"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public enableTouch(Z)V
    .locals 3

    .line 268
    iput-boolean p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mTouchEnabled:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 270
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 271
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/TwoStateImageView;->setEnabled(Z)V

    const/16 p1, 0xff

    .line 272
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setAlpha(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 274
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 275
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/TwoStateImageView;->setEnabled(Z)V

    const/16 v0, 0x5a

    .line 276
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setAlpha(I)V

    .line 277
    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    .line 279
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_flashmode_key"

    iget v1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    const-string v2, "off"

    invoke-virtual {p1, v0, v2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 280
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_video_flashmode_key"

    iget p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {p1, v0, v2, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :goto_0
    return-void
.end method

.method public getCurrentIndex()I
    .locals 0

    .line 244
    iget p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    return p0
.end method

.method public getDrawableList()[I
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 248
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 252
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 256
    iget-boolean p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    if-eqz p0, :cond_0

    const-string p0, "pref_camera2_video_flashmode_key"

    return-object p0

    :cond_0
    const-string p0, "pref_camera2_flashmode_key"

    return-object p0
.end method

.method public getNeedCameraId()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public init(Landroid/content/Context;Z)V
    .locals 3

    .line 118
    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    .line 119
    iput-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    .line 120
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0704a9

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mItemSize:I

    .line 121
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07018e

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mTopOffset:I

    .line 122
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07039b

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mConainerTop:I

    .line 123
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const p2, 0x7f090301

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mParent:Landroid/view/View;

    .line 124
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    .line 127
    iget-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    if-eqz p2, :cond_1

    .line 129
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result p2

    if-ne p1, p2, :cond_0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result p1

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    :goto_0
    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    const-string p1, "pref_camera2_video_flashmode_key"

    goto :goto_1

    :cond_1
    const-string p1, "pref_camera2_flashmode_key"

    .line 133
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {p2, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p2

    .line 134
    iget-boolean v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    const v1, 0x7f03004d

    const v2, 0x7f03004c

    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    .line 135
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->TORCH_THREE_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 136
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 137
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    goto :goto_3

    :cond_2
    if-nez v0, :cond_4

    .line 138
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getConfigMacroDistanceCameraId()I

    move-result p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    if-ne p2, v0, :cond_3

    goto :goto_2

    .line 143
    :cond_3
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->FLASH_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 144
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 145
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    goto :goto_3

    .line 139
    :cond_4
    :goto_2
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->TORCH_TWO_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 140
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0300b7

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 141
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0300b8

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 147
    :goto_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {p2, p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    .line 148
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_7

    .line 151
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    if-eqz p1, :cond_6

    const-string p2, "torch"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    const-string p2, "on"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 152
    :cond_5
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, p2

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getColorDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 153
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 155
    :cond_6
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, p2

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 158
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->flashIsEnable()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    .line 159
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->enableTouch(Z)V

    goto :goto_5

    :cond_8
    const/4 p1, 0x0

    .line 161
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->enableTouch(Z)V

    .line 163
    :goto_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 303
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isFlashDisable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 304
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/ui/FlashSwitcher$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/FlashSwitcher$1;-><init>(Lcom/android/camera/ui/FlashSwitcher;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 317
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 318
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_2

    .line 322
    :cond_1
    iget p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    .line 323
    iget-boolean p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    if-eqz p1, :cond_3

    .line 325
    iget p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    if-ne p1, v0, :cond_2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result p1

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    :goto_0
    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    const-string p1, "pref_camera2_video_flashmode_key"

    goto :goto_1

    :cond_3
    const-string p1, "pref_camera2_flashmode_key"

    .line 329
    :goto_1
    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FlashSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    .line 330
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    iget p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {v0, p1, v1, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_4
    :goto_2
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 291
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 292
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 286
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 6

    .line 343
    iget-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 344
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "on"

    const-string v4, "torch"

    const/4 v5, -0x1

    if-nez v2, :cond_5

    const-string v1, "pref_camera2_video_flashmode_key"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 346
    :cond_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result p1

    if-ne v0, p1, :cond_1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    .line 347
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 348
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    if-eq v0, v5, :cond_4

    if-eqz p1, :cond_3

    .line 350
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 351
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, v0

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getColorDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 352
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 354
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, v0

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_4
    :goto_0
    return-void

    .line 359
    :cond_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 360
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    if-eq v0, v5, :cond_8

    if-eqz p1, :cond_7

    .line 362
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 363
    :cond_6
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, v0

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getColorDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 364
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 366
    :cond_7
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, v0

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_8
    :goto_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 335
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f0704a6

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setFlashColorDrawable(Z)V
    .locals 3

    .line 382
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/android/camera/ui/FlashSwitcher;->FLASH_DRAW_IDS:[I

    const-string v2, "auto"

    invoke-direct {p0, v2}, Lcom/android/camera/ui/FlashSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result v2

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 383
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    const v1, 0x7f0602f2

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    const v1, 0x7f060312

    :goto_0
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 384
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 385
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 386
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public showRotateToast(II)V
    .locals 2

    .line 391
    iget-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    const/4 v0, 0x0

    .line 393
    iput-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    :cond_0
    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    const/4 p2, 0x0

    .line 398
    :cond_1
    new-instance v0, Lcom/android/camera/ui/RotateTextToast;

    iget-object v1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, p1, p2}, Lcom/android/camera/ui/RotateTextToast;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    const/16 p1, 0x5a

    if-eq p2, p1, :cond_2

    const/16 p1, 0x10e

    if-eq p2, p1, :cond_2

    .line 400
    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->useTopMargin()V

    .line 402
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher;->mRotateTextToast:Lcom/android/camera/ui/RotateTextToast;

    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->show()V

    return-void
.end method

.method public updateWhenChangeCamera(Landroid/content/Context;Z)V
    .locals 3

    .line 167
    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    .line 168
    iput-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    .line 169
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    .line 171
    iget-boolean p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    if-eqz p2, :cond_1

    .line 173
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result p2

    if-ne p1, p2, :cond_0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result p1

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    :goto_0
    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    const-string p1, "pref_camera2_video_flashmode_key"

    goto :goto_1

    :cond_1
    const-string p1, "pref_camera2_flashmode_key"

    .line 177
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {p2, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p2

    .line 178
    iget-boolean v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mIsVideoFlash:Z

    const v1, 0x7f03004d

    const v2, 0x7f03004c

    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    .line 179
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->TORCH_THREE_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 180
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 181
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    goto :goto_3

    :cond_2
    if-nez v0, :cond_4

    .line 182
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getConfigMacroDistanceCameraId()I

    move-result p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    if-ne p2, v0, :cond_3

    goto :goto_2

    .line 187
    :cond_3
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->FLASH_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 188
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 189
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    goto :goto_3

    .line 183
    :cond_4
    :goto_2
    sget-object p2, Lcom/android/camera/ui/FlashSwitcher;->TORCH_TWO_DRAW_IDS:[I

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    .line 184
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0300b7

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntries:[Ljava/lang/String;

    .line 185
    iget-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0300b8

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 191
    :goto_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    iget v0, p0, Lcom/android/camera/ui/FlashSwitcher;->mCameraId:I

    invoke-virtual {p2, p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    .line 192
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_7

    .line 195
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    if-eqz p1, :cond_6

    const-string p2, "torch"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mFlashValue:Ljava/lang/String;

    const-string p2, "on"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 196
    :cond_5
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, p2

    invoke-direct {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->getColorDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 197
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 199
    :cond_6
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIcons:[I

    iget p2, p0, Lcom/android/camera/ui/FlashSwitcher;->mCurrentIndex:I

    aget p1, p1, p2

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 202
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/android/camera/ui/FlashSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->flashIsEnable()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    .line 203
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->enableTouch(Z)V

    goto :goto_5

    :cond_8
    const/4 p1, 0x0

    .line 205
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FlashSwitcher;->enableTouch(Z)V

    :goto_5
    return-void
.end method
