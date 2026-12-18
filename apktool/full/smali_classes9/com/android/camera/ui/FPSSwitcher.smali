.class public Lcom/android/camera/ui/FPSSwitcher;
.super Lcom/android/camera/ui/BackgroundRotateImageView;
.source "FPSSwitcher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/android/camera/SettingsManager$Listener;


# static fields
.field private static final FPS_DRAW_IDS:[I

.field private static final TAG:Ljava/lang/String; = "CAM_FPSSwitcher"


# instance fields
.field private mCameraId:I

.field private mConainerTop:I

.field private mContext:Landroid/content/Context;

.field private mCurrentIndex:I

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

    const v0, 0x7f080225

    const v1, 0x7f080227

    .line 63
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/FPSSwitcher;->FPS_DRAW_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 82
    invoke-direct {p0, p1}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 60
    iput-boolean v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mIsVisible:Z

    const/4 v0, 0x0

    .line 71
    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTranslationX:F

    .line 72
    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTranslationY:F

    const-string v0, "30"

    .line 75
    iput-object v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mValue:Ljava/lang/String;

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTopOffset:I

    .line 79
    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mConainerTop:I

    .line 83
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FPSSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/BackgroundRotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    .line 60
    iput-boolean p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mTouchEnabled:Z

    .line 61
    iput-boolean p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mIsVisible:Z

    const/4 p2, 0x0

    .line 71
    iput p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mTranslationX:F

    .line 72
    iput p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mTranslationY:F

    const-string p2, "30"

    .line 75
    iput-object p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 78
    iput p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mTopOffset:I

    .line 79
    iput p2, p0, Lcom/android/camera/ui/FPSSwitcher;->mConainerTop:I

    .line 88
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FPSSwitcher;->init(Landroid/content/Context;)V

    return-void
.end method

.method private getIndexByDrawableValue(I)I
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    .line 151
    :goto_0
    sget-object v1, Lcom/android/camera/ui/FPSSwitcher;->FPS_DRAW_IDS:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 152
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

    const-string p0, "60"

    .line 125
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fps value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; index = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_FPSSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private getValueFromIndex(I)Ljava/lang/String;
    .locals 2

    const/4 p0, 0x1

    if-ne p0, p1, :cond_0

    const-string p0, "60"

    goto :goto_0

    :cond_0
    const-string p0, "30"

    .line 141
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fps index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; value = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_FPSSwitcher"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 92
    iput-object p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mContext:Landroid/content/Context;

    .line 93
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0704a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mItemSize:I

    .line 94
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTopOffset:I

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07039b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mConainerTop:I

    .line 96
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getRootView()Landroid/widget/FrameLayout;

    move-result-object p1

    const v0, 0x7f090301

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mParent:Landroid/view/View;

    .line 97
    invoke-virtual {p0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_fps_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 100
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FPSSwitcher;->getIndexFromValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mCurrentIndex:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 103
    sget-object v0, Lcom/android/camera/ui/FPSSwitcher;->FPS_DRAW_IDS:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 105
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->registerListener(Lcom/android/camera/SettingsManager$Listener;)V

    .line 106
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lcom/android/camera/ui/FPSSwitcher;->mTouchEnabled:Z

    if-eqz v0, :cond_0

    .line 116
    invoke-super {p0, p1}, Landroid/widget/ImageView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x0

    .line 118
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public enableTouch(Z)V
    .locals 0

    .line 146
    iput-boolean p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mTouchEnabled:Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 187
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    .line 188
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwitchingMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    iget p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mCurrentIndex:I

    add-int/lit8 p1, p1, 0x1

    sget-object v0, Lcom/android/camera/ui/FPSSwitcher;->FPS_DRAW_IDS:[I

    array-length v1, v0

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mCurrentIndex:I

    .line 192
    invoke-direct {p0, p1}, Lcom/android/camera/ui/FPSSwitcher;->getValueFromIndex(I)Ljava/lang/String;

    move-result-object p1

    .line 193
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_fps_key"

    invoke-virtual {v1, v2, p1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 194
    iget p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mCurrentIndex:I

    const/4 v1, -0x1

    if-eq p1, v1, :cond_1

    .line 195
    aget p1, v0, p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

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

    .line 168
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 169
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 163
    invoke-super {p0, p1}, Lcom/android/camera/ui/RotateImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onSettingsChanged(Ljava/lang/String;)V
    .locals 0

    .line 201
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string p0, "pref_camera2_fps_key"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 203
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 179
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

    .line 110
    iput p1, p0, Lcom/android/camera/ui/FPSSwitcher;->mCurrentIndex:I

    return-void
.end method
