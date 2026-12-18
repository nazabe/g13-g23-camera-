.class public Lcom/android/camera/ui/HDRSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "HDRSwitcher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final HDR_DRAW_IDS:[I

.field private static final TAG:Ljava/lang/String; = "CAM_HDRSwitcher"


# instance fields
.field private mConainerTop:I

.field private mContext:Landroid/content/Context;

.field private mCurrentIndex:I

.field private mEntries:[Ljava/lang/String;

.field private mEntryValues:[Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mIsVisible:Z

.field private mItemSize:I

.field private mParent:Landroid/view/View;

.field private mSettingsContainer:Landroid/widget/FrameLayout;

.field private mTopOffset:I

.field private mTouchEnabled:Z

.field private mTranslationX:F

.field private mTranslationY:F

.field private mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x7f080238

    const v1, 0x7f08023b

    .line 66
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 85
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTouchEnabled:Z

    .line 64
    iput-boolean v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mIsVisible:Z

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTranslationX:F

    .line 75
    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTranslationY:F

    const-string v0, "off"

    .line 78
    iput-object v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTopOffset:I

    .line 82
    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mConainerTop:I

    .line 86
    invoke-direct {p0, p1}, Lcom/android/camera/ui/HDRSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 63
    iput-boolean p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mTouchEnabled:Z

    .line 64
    iput-boolean p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mIsVisible:Z

    const/4 p2, 0x0

    .line 74
    iput p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mTranslationX:F

    .line 75
    iput p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mTranslationY:F

    const-string p2, "off"

    .line 78
    iput-object p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 81
    iput p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mTopOffset:I

    .line 82
    iput p2, p0, Lcom/android/camera/ui/HDRSwitcher;->mConainerTop:I

    .line 91
    invoke-direct {p0, p1}, Lcom/android/camera/ui/HDRSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method private getIndexByDrawableValue(I)I
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    .line 181
    :goto_0
    sget-object v1, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 182
    aget v1, v1, v0

    if-ne p1, v1, :cond_0

    move p0, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return p0
.end method

.method private getIndexFromValue(Ljava/lang/String;)I
    .locals 2

    const-string p0, "off"

    .line 131
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hdr value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_HDRSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 2

    const/4 p0, 0x1

    if-ne p0, p1, :cond_0

    const-string p0, "off"

    goto :goto_0

    :cond_0
    const-string p0, "auto"

    .line 147
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hdr index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_HDRSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 95
    iput-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mItemSize:I

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTopOffset:I

    .line 98
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07039b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mConainerTop:I

    .line 99
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v0, 0x7f090301

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mParent:Landroid/view/View;

    .line 100
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 102
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 103
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_hdr_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 104
    iget-object v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030058

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mEntries:[Ljava/lang/String;

    .line 105
    iget-object v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030059

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 106
    invoke-direct {p0, p1}, Lcom/android/camera/ui/HDRSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 109
    sget-object v0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 111
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 112
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public changeHDRState(Z)V
    .locals 3

    .line 191
    iget v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    if-ltz v0, :cond_1

    .line 192
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    iget v2, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 193
    iget-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    const v1, 0x7f0602f2

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    const v1, 0x7f060312

    :goto_0
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 194
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 195
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 196
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lcom/android/camera/ui/HDRSwitcher;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    .line 122
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x0

    .line 124
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public enableTouch(Z)V
    .locals 0

    .line 176
    iput-boolean p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mTouchEnabled:Z

    return-void
.end method

.method public getCurrentIndex()I
    .locals 0

    .line 156
    iget p0, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    return p0
.end method

.method public getDrawableList()[I
    .locals 0

    .line 152
    sget-object p0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/android/camera/ui/HDRSwitcher;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/android/camera/ui/HDRSwitcher;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "pref_camera2_hdr_key"

    return-object p0
.end method

.method public getNeedCameraId()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 246
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 247
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    iget p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    add-int/lit8 p1, p1, 0x1

    sget-object v0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    .line 251
    invoke-direct {p0, p1}, Lcom/android/camera/ui/HDRSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object p1

    .line 252
    iget-object p0, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p0

    .line 253
    invoke-static {p0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p0

    .line 254
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_hdr_key"

    invoke-virtual {v0, v1, p1, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 226
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 227
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 221
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 2

    .line 259
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_hdr_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 261
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 262
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 263
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 264
    invoke-direct {p0, p1}, Lcom/android/camera/ui/HDRSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 266
    sget-object v0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 237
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

.method public setCurrentIndex(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    return-void
.end method

.method public updateWhenChangeCamera(Landroid/content/Context;)V
    .locals 4

    .line 202
    iput-object p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    .line 203
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 204
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 205
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_hdr_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 208
    iget-object v2, p0, Lcom/android/camera/ui/HDRSwitcher;->mContext:Landroid/content/Context;

    const v3, 0x7f12037e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 209
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3, v1, v2, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 212
    :cond_0
    invoke-direct {p0, v0}, Lcom/android/camera/ui/HDRSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/HDRSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 214
    sget-object v0, Lcom/android/camera/ui/HDRSwitcher;->HDR_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method
