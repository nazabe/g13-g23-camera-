.class public Lcom/android/camera/ui/FormatSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "FormatSwitcher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final Format_DRAW_IDS:[I

.field private static final TAG:Ljava/lang/String; = "CAM_FormatSwitcher"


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

.field private mTopOffset:I

.field private mTouchEnabled:Z

.field private mTranslationX:F

.field private mTranslationY:F

.field private mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f080221

    const v1, 0x7f080223

    const v2, 0x7f08021f

    .line 63
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 84
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 60
    iput-boolean v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mIsVisible:Z

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTranslationX:F

    .line 73
    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTranslationY:F

    const-string v0, "jpg"

    .line 76
    iput-object v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 79
    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTopOffset:I

    .line 80
    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mConainerTop:I

    .line 85
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FormatSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 60
    iput-boolean p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mIsVisible:Z

    const/4 p2, 0x0

    .line 72
    iput p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mTranslationX:F

    .line 73
    iput p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mTranslationY:F

    const-string p2, "jpg"

    .line 76
    iput-object p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 79
    iput p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mTopOffset:I

    .line 80
    iput p2, p0, Lcom/android/camera/ui/FormatSwitcher;->mConainerTop:I

    .line 90
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FormatSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method private getIndexByDrawableValue(I)I
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    .line 183
    :goto_0
    sget-object v1, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 184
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

    const-string p0, "raw"

    .line 128
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const-string p0, "jpg_raw"

    .line 130
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 135
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "format value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_FormatSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 2

    const/4 p0, 0x1

    if-ne p0, p1, :cond_0

    const-string p0, "raw"

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    if-ne p0, p1, :cond_1

    const-string p0, "jpg_raw"

    goto :goto_0

    :cond_1
    const-string p0, "jpg"

    .line 148
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "format index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_FormatSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 94
    iput-object p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mContext:Landroid/content/Context;

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mItemSize:I

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTopOffset:I

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07039b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mConainerTop:I

    .line 98
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v0, 0x7f090301

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mParent:Landroid/view/View;

    .line 99
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_photo_format_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03012c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mEntries:[Ljava/lang/String;

    .line 102
    iget-object v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03012d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mEntryValues:[Ljava/lang/String;

    .line 103
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FormatSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 106
    sget-object v0, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 108
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 109
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    .line 119
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x0

    .line 121
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public enableTouch(Z)V
    .locals 0

    .line 178
    iput-boolean p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mTouchEnabled:Z

    return-void
.end method

.method public getCurrentIndex()I
    .locals 2

    .line 157
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_photo_format_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FormatSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    return v0
.end method

.method public getDrawableList()[I
    .locals 0

    .line 153
    sget-object p0, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    return-object p0
.end method

.method public getEntries()[Ljava/lang/String;
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/android/camera/ui/FormatSwitcher;->mEntries:[Ljava/lang/String;

    return-object p0
.end method

.method public getEntryValues()[Ljava/lang/String;
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/android/camera/ui/FormatSwitcher;->mEntryValues:[Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, "pref_camera2_photo_format_key"

    return-object p0
.end method

.method public getNeedCameraId()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 219
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 220
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    iget p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    add-int/lit8 p1, p1, 0x1

    sget-object v0, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    .line 224
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FormatSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_photo_format_key"

    invoke-virtual {p1, v0, p0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 200
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 201
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 195
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 1

    .line 230
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "pref_camera2_photo_format_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 232
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 233
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FormatSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 235
    sget-object v0, Lcom/android/camera/ui/FormatSwitcher;->Format_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 211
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

    .line 113
    iput p1, p0, Lcom/android/camera/ui/FormatSwitcher;->mCurrentIndex:I

    return-void
.end method
