.class public Lcom/android/camera/ui/CountDownView;
.super Landroid/widget/FrameLayout;
.source "CountDownView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/CountDownView$MainHandler;,
        Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;
    }
.end annotation


# static fields
.field private static final SET_TIMER_TEXT:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_CountDownView"

.field private static mBeepOnce:I

.field private static mBeepTwice:I

.field private static mSoundPool:Landroid/media/SoundPool;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCountDownAnim:Landroid/view/animation/Animation;

.field private mCountDownTime:I

.field private mCountDownTitle:Landroid/widget/TextView;

.field private final mHandler:Landroid/os/Handler;

.field private mListener:Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;

.field private mPlaySound:Z

.field private mRemainingSecondsView:Lcom/android/camera/ui/RotateTextView;

.field private mRemainingSecs:I

.field private moreLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private rotateViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private sensorUtil:Lcom/android/camera/ui/RotateSensorUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 50
    iput-object p2, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    const/4 p2, 0x0

    .line 52
    iput p2, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecs:I

    .line 59
    iput p2, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTime:I

    .line 60
    new-instance p2, Lcom/android/camera/ui/CountDownView$MainHandler;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/CountDownView$MainHandler;-><init>(Lcom/android/camera/ui/CountDownView;)V

    iput-object p2, p0, Lcom/android/camera/ui/CountDownView;->mHandler:Landroid/os/Handler;

    .line 62
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/CountDownView;->rotateViews:Ljava/util/ArrayList;

    .line 63
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/CountDownView;->moreLines:Ljava/util/List;

    .line 67
    iput-object p1, p0, Lcom/android/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    const p2, 0x7f010018

    .line 68
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/CountDownView;->mCountDownAnim:Landroid/view/animation/Animation;

    .line 69
    new-instance p2, Lcom/android/camera/ui/CountDownView$1;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/ui/CountDownView$1;-><init>(Lcom/android/camera/ui/CountDownView;Landroid/content/Context;)V

    .line 82
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic access$000()Landroid/media/SoundPool;
    .locals 1

    .line 45
    sget-object v0, Lcom/android/camera/ui/CountDownView;->mSoundPool:Landroid/media/SoundPool;

    return-object v0
.end method

.method static synthetic access$002(Landroid/media/SoundPool;)Landroid/media/SoundPool;
    .locals 0

    .line 45
    sput-object p0, Lcom/android/camera/ui/CountDownView;->mSoundPool:Landroid/media/SoundPool;

    return-object p0
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 45
    sput p0, Lcom/android/camera/ui/CountDownView;->mBeepOnce:I

    return p0
.end method

.method static synthetic access$202(I)I
    .locals 0

    .line 45
    sput p0, Lcom/android/camera/ui/CountDownView;->mBeepTwice:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/CountDownView;)I
    .locals 0

    .line 45
    iget p0, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecs:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/CountDownView;I)I
    .locals 0

    .line 45
    iput p1, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecs:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/CountDownView;)Landroid/os/Handler;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/CountDownView;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/android/camera/ui/CountDownView;->remainingSecondsChanged(I)V

    return-void
.end method

.method private addViews()V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->rotateViews:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecondsView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->rotateViews:Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private remainingSecondsChanged(I)V
    .locals 8

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start countDown remaining time = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CountDownView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iput p1, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecs:I

    .line 96
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->moreLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 97
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getMoreLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/CountDownView;->moreLines:Ljava/util/List;

    if-nez p1, :cond_3

    const/4 p1, 0x4

    .line 100
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 102
    iget-object p1, p0, Lcom/android/camera/ui/CountDownView;->mListener:Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;

    invoke-interface {p1}, Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;->onCountDownFinished()V

    .line 103
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p1

    .line 104
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result p1

    .line 105
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_hdr_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 106
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 108
    :cond_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v1, 0x13

    if-ne p1, v1, :cond_2

    iget-object p1, p0, Lcom/android/camera/ui/CountDownView;->moreLines:Ljava/util/List;

    .line 109
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 110
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 112
    :cond_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0xe

    if-ne p1, v0, :cond_7

    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->moreLines:Ljava/util/List;

    .line 113
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    goto :goto_2

    .line 117
    :cond_3
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 118
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecondsView:Lcom/android/camera/ui/RotateTextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-boolean v0, p0, Lcom/android/camera/ui/CountDownView;->mPlaySound:Z

    if-eqz v0, :cond_6

    sget-object v1, Lcom/android/camera/ui/CountDownView;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v1, :cond_6

    const/4 v0, 0x3

    if-ge p1, v0, :cond_5

    .line 127
    iget p1, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTime:I

    if-gt p1, v0, :cond_4

    goto :goto_0

    .line 130
    :cond_4
    sget v2, Lcom/android/camera/ui/CountDownView;->mBeepTwice:I

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I

    goto :goto_1

    .line 128
    :cond_5
    :goto_0
    sget v2, Lcom/android/camera/ui/CountDownView;->mBeepOnce:I

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I

    .line 134
    :cond_6
    :goto_1
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_7
    :goto_2
    return-void
.end method

.method private startAnim()V
    .locals 3

    .line 159
    new-instance v0, Lcom/android/camera/ui/RotateSensorUtil;

    iget-object v1, p0, Lcom/android/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/camera/ui/CountDownView;->rotateViews:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/ui/RotateSensorUtil;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/android/camera/ui/CountDownView;->sensorUtil:Lcom/android/camera/ui/RotateSensorUtil;

    return-void
.end method


# virtual methods
.method public cancelCountDown()V
    .locals 2

    .line 180
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/ui/CountDownView$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/CountDownView$2;-><init>(Lcom/android/camera/ui/CountDownView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public isCountingDown()Z
    .locals 0

    .line 86
    iget p0, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecs:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 147
    iget-object p1, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    if-nez p1, :cond_0

    return-void

    .line 148
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0700ce

    .line 150
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 151
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 140
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    const v0, 0x7f0902b4

    .line 141
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateTextView;

    iput-object v0, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecondsView:Lcom/android/camera/ui/RotateTextView;

    const v0, 0x7f0900da

    .line 142
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    return-void
.end method

.method public setCountDownFinishedListener(Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/android/camera/ui/CountDownView;->mListener:Lcom/android/camera/ui/CountDownView$OnCountDownFinishedListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 5

    .line 205
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->mRemainingSecondsView:Lcom/android/camera/ui/RotateTextView;

    neg-int v1, p1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 206
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 207
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 208
    iget-object v1, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 210
    invoke-virtual {p0, v2, v2}, Landroid/widget/FrameLayout;->measure(II)V

    .line 211
    iget-object v1, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v1

    :cond_0
    const/16 v3, 0x5a

    if-eq p1, v3, :cond_2

    const/16 v3, 0x10e

    if-eq p1, v3, :cond_1

    :goto_0
    move p1, v2

    goto :goto_1

    :cond_1
    sub-int/2addr v0, v1

    .line 220
    div-int/lit8 v2, v0, 0x2

    goto :goto_0

    :cond_2
    sub-int/2addr v0, v1

    .line 216
    div-int/lit8 v2, v0, 0x2

    neg-int p1, v2

    move v4, v2

    move v2, p1

    move p1, v4

    .line 227
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    int-to-float v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 228
    iget-object p0, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTitle:Landroid/widget/TextView;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTranslationY(F)V

    return-void
.end method

.method public startCountDown(IZ)V
    .locals 1

    if-gtz p1, :cond_0

    .line 168
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid input for countdown timer: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " seconds"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_CountDownView"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 171
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 172
    iput-boolean p2, p0, Lcom/android/camera/ui/CountDownView;->mPlaySound:Z

    .line 173
    iput p1, p0, Lcom/android/camera/ui/CountDownView;->mCountDownTime:I

    .line 174
    invoke-direct {p0, p1}, Lcom/android/camera/ui/CountDownView;->remainingSecondsChanged(I)V

    return-void
.end method
