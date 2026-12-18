.class public Lcom/android/camera/ui/TimeSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "TimeSwitcher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_TimeSwitcher"

.field private static final TIME_DRAW_IDS:[I


# instance fields
.field private mCameraId:I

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

.field private mTimerValue:Ljava/lang/String;

.field private mTopOffset:I

.field private mTouchEnabled:Z

.field private mTranslationX:F

.field private mTranslationY:F

.field private mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f0803ea

    const v1, 0x7f0803e8

    const v2, 0x7f0803ec

    .line 62
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 84
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 59
    iput-boolean v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTouchEnabled:Z

    .line 60
    iput-boolean v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mIsVisible:Z

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTranslationX:F

    .line 72
    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTranslationY:F

    const-string v0, "off"

    .line 75
    iput-object v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTopOffset:I

    .line 79
    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mConainerTop:I

    .line 85
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 59
    iput-boolean p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mTouchEnabled:Z

    .line 60
    iput-boolean p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mIsVisible:Z

    const/4 p2, 0x0

    .line 71
    iput p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mTranslationX:F

    .line 72
    iput p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mTranslationY:F

    const-string p2, "off"

    .line 75
    iput-object p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 78
    iput p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mTopOffset:I

    .line 79
    iput p2, p0, Lcom/android/camera/ui/TimeSwitcher;->mConainerTop:I

    .line 90
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method private getIndexByDrawableValue(I)I
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    .line 198
    :goto_0
    sget-object v1, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 199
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

    const-string p0, "10"

    .line 144
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const-string p0, "3"

    .line 146
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 151
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "time value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_TimeSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 2

    const/4 p0, 0x2

    if-ne p0, p1, :cond_0

    const-string p0, "10"

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    if-ne p0, p1, :cond_1

    const-string p0, "3"

    goto :goto_0

    :cond_1
    const-string p0, "0"

    .line 164
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "time index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_TimeSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 94
    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mItemSize:I

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTopOffset:I

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07039b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mConainerTop:I

    .line 98
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v0, 0x7f090301

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mParent:Landroid/view/View;

    .line 99
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCameraId:I

    .line 101
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result p1

    .line 102
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_timer_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    .line 103
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0300ab

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntries:[Ljava/lang/String;

    .line 104
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0300ac

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 105
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 108
    sget-object v0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 110
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 111
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 134
    iget-boolean v0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    .line 135
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x0

    .line 137
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public enableTouch(Z)V
    .locals 0

    .line 193
    iput-boolean p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTouchEnabled:Z

    return-void
.end method

.method public getCurrentIndex()I
    .locals 0

    .line 173
    iget p0, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    return p0
.end method

.method public getDrawableList()[I
    .locals 0

    .line 169
    sget-object p0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "pref_camera2_timer_key"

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

    .line 235
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 236
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    iget p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    add-int/lit8 p1, p1, 0x1

    sget-object v0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    .line 240
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    .line 241
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCameraId:I

    .line 242
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result p1

    .line 243
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_timer_key"

    iget-object p0, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    invoke-virtual {v0, v1, p0, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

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

    .line 215
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 216
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 210
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 2

    .line 248
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_timer_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 250
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 251
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result p1

    .line 252
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    .line 253
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 255
    sget-object v0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 226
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

    .line 129
    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    return-void
.end method

.method public updateWhenChangeCamera(Landroid/content/Context;)V
    .locals 2

    .line 115
    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    .line 116
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCameraId:I

    .line 117
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result p1

    .line 118
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_timer_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    .line 119
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0300ab

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntries:[Ljava/lang/String;

    .line 120
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0300ac

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 121
    iget-object p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mTimerValue:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/TimeSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/TimeSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 124
    sget-object v0, Lcom/android/camera/ui/TimeSwitcher;->TIME_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method
