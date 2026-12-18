.class public Lcom/android/camera/ui/RatioSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "RatioSwitcher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final PHOTO_RATIO_DRAW_IDS:[I

.field private static final TAG:Ljava/lang/String; = "CAM_RatioSwitcher"

.field private static final VIDEO_RATIO_DRAW_IDS:[I


# instance fields
.field private mCameraId:I

.field private mConainerTop:I

.field private mContext:Landroid/content/Context;

.field private mCurrentIcons:[I

.field private mCurrentIndex:I

.field private mEntries:[Ljava/lang/String;

.field private mEntryValues:[Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mIsVideoRatio:Z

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
    .locals 3

    const v0, 0x7f08032e

    const v1, 0x7f080330

    const v2, 0x7f080332

    .line 63
    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/RatioSwitcher;->PHOTO_RATIO_DRAW_IDS:[I

    .line 69
    filled-new-array {v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/RatioSwitcher;->VIDEO_RATIO_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Z)V
    .locals 0

    .line 96
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 60
    iput-boolean p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVisible:Z

    const/4 p2, 0x0

    .line 78
    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mTranslationX:F

    .line 79
    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mTranslationY:F

    const-string p2, "ratio_4_3"

    .line 82
    iput-object p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 85
    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mTopOffset:I

    .line 86
    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mConainerTop:I

    .line 97
    invoke-direct {p0, p1, p3}, Lcom/android/camera/ui/RatioSwitcher;->init(Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 91
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 60
    iput-boolean v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVisible:Z

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mTranslationX:F

    .line 79
    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mTranslationY:F

    const-string v0, "ratio_4_3"

    .line 82
    iput-object v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mTopOffset:I

    .line 86
    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mConainerTop:I

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RatioSwitcher;->init(Landroid/content/Context;Z)V

    return-void
.end method

.method private getIndexFromValue(Ljava/lang/String;)I
    .locals 3

    .line 174
    iget-boolean p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, "ratio_full"

    if-eqz p0, :cond_1

    .line 175
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_0

    .line 181
    :cond_1
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    const-string p0, "ratio_16_9"

    .line 183
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 189
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ratio value = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_RatioSwitcher"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 3

    .line 195
    iget-boolean p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    const-string v0, "ratio_full"

    const-string v1, "ratio_16_9"

    const/4 v2, 0x1

    if-eqz p0, :cond_0

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_0
    if-ne v2, p1, :cond_2

    :cond_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    const/4 p0, 0x2

    if-ne p0, p1, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "ratio_4_3"

    .line 210
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ratio index = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_RatioSwitcher"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private init(Landroid/content/Context;Z)V
    .locals 1

    .line 101
    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    .line 102
    iput-boolean p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    .line 103
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0704a9

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mItemSize:I

    .line 104
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07018e

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mTopOffset:I

    .line 105
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07039b

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mConainerTop:I

    .line 106
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const p2, 0x7f090301

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mParent:Landroid/view/View;

    .line 107
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iget-boolean p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    if-eqz p1, :cond_0

    .line 111
    sget-object p1, Lcom/android/camera/ui/RatioSwitcher;->VIDEO_RATIO_DRAW_IDS:[I

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    .line 112
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f030168

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntries:[Ljava/lang/String;

    .line 113
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f030169

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntryValues:[Ljava/lang/String;

    const-string p1, "pref_camera2_video_aspect_ratio_key"

    goto :goto_0

    .line 115
    :cond_0
    sget-object p1, Lcom/android/camera/ui/RatioSwitcher;->PHOTO_RATIO_DRAW_IDS:[I

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    .line 117
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03012e

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntries:[Ljava/lang/String;

    .line 118
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03012f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntryValues:[Ljava/lang/String;

    const-string p1, "pref_camera2_photo_aspect_ratio_key"

    .line 120
    :goto_0
    iget-object p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p2

    invoke-interface {p2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mCameraId:I

    .line 121
    invoke-static {p2}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p2

    .line 122
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RatioSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1

    .line 126
    iget-object p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    aget p1, p2, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 128
    :cond_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 129
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 164
    iget-boolean v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    .line 165
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x0

    .line 167
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public enableTouch(Z)V
    .locals 0

    .line 252
    iput-boolean p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mTouchEnabled:Z

    return-void
.end method

.method public getCurrentIndex()I
    .locals 3

    .line 220
    iget-boolean v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    if-eqz v0, :cond_0

    const-string v0, "pref_camera2_video_aspect_ratio_key"

    goto :goto_0

    :cond_0
    const-string v0, "pref_camera2_photo_aspect_ratio_key"

    .line 225
    :goto_0
    iget-object v1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    .line 226
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v1

    .line 227
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/RatioSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    return v0
.end method

.method public getDrawableList()[I
    .locals 0

    .line 215
    iget-object p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 232
    iget-object p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 240
    iget-boolean p0, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    if-eqz p0, :cond_0

    const-string p0, "pref_camera2_video_aspect_ratio_key"

    return-object p0

    :cond_0
    const-string p0, "pref_camera2_photo_aspect_ratio_key"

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

    .line 282
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_2

    .line 283
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 284
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 288
    :cond_0
    iget-boolean p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    if-eqz p1, :cond_1

    const-string p1, "pref_camera2_video_aspect_ratio_key"

    goto :goto_0

    :cond_1
    const-string p1, "pref_camera2_photo_aspect_ratio_key"

    .line 293
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    .line 294
    iget-object v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCameraId:I

    .line 295
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v0

    .line 296
    iget v1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    invoke-direct {p0, v1}, Lcom/android/camera/ui/RatioSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object p0

    .line 297
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, p1, p0, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_2
    :goto_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 263
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 264
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 258
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 4

    .line 302
    iget-object v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 303
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v0

    .line 304
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v1, "pref_camera2_video_aspect_ratio_key"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_2

    const-string v1, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 313
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 314
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RatioSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    if-eq p1, v3, :cond_1

    .line 316
    iget-object v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void

    .line 306
    :cond_2
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 307
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RatioSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    if-eq p1, v3, :cond_3

    .line 309
    iget-object v0, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_3
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 274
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

    .line 159
    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    return-void
.end method

.method public updateWhenChangeCamera(Landroid/content/Context;Z)V
    .locals 1

    .line 133
    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    .line 134
    iput-boolean p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    .line 135
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCameraId:I

    .line 137
    iget-boolean p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mIsVideoRatio:Z

    if-eqz p1, :cond_0

    .line 139
    sget-object p1, Lcom/android/camera/ui/RatioSwitcher;->VIDEO_RATIO_DRAW_IDS:[I

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    .line 140
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f030168

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntries:[Ljava/lang/String;

    .line 141
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f030169

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntryValues:[Ljava/lang/String;

    const-string p1, "pref_camera2_video_aspect_ratio_key"

    goto :goto_0

    .line 143
    :cond_0
    sget-object p1, Lcom/android/camera/ui/RatioSwitcher;->PHOTO_RATIO_DRAW_IDS:[I

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    .line 145
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03012e

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntries:[Ljava/lang/String;

    .line 146
    iget-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03012f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mEntryValues:[Ljava/lang/String;

    const-string p1, "pref_camera2_photo_aspect_ratio_key"

    .line 148
    :goto_0
    iget-object p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mContext:Landroid/content/Context;

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p2

    invoke-interface {p2}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mCameraId:I

    .line 149
    invoke-static {p2}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p2

    .line 150
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RatioSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIndex:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1

    .line 154
    iget-object p2, p0, Lcom/android/camera/ui/RatioSwitcher;->mCurrentIcons:[I

    aget p1, p2, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method
