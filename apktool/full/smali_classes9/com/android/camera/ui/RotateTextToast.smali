.class public Lcom/android/camera/ui/RotateTextToast;
.super Ljava/lang/Object;
.source "RotateTextToast.java"


# static fields
.field private static final TOAST_DURATION:I = 0xbb8


# instance fields
.field private hasDoubleTopMargin:Z

.field private hasFilterTopMargin:Z

.field private hasLowTopMargin:Z

.field private hasOrientation:Z

.field private hasProTopMargin:Z

.field private hasTopMargin:Z

.field private mActivity:Landroid/app/Activity;

.field private mContainer:Landroid/widget/FrameLayout;

.field private mCurOrientation:I

.field private mHandler:Landroid/os/Handler;

.field private mInkOffset:I

.field private mLayoutRoot:Landroid/view/ViewGroup;

.field private mOrientation:I

.field private final mRunnable:Ljava/lang/Runnable;

.field private mText:Ljava/lang/String;

.field public mToast:Landroid/widget/FrameLayout;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 4

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasTopMargin:Z

    .line 46
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasDoubleTopMargin:Z

    .line 47
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasLowTopMargin:Z

    .line 48
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasOrientation:Z

    .line 49
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasFilterTopMargin:Z

    .line 50
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasProTopMargin:Z

    .line 137
    new-instance v0, Lcom/android/camera/ui/RotateTextToast$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/RotateTextToast$1;-><init>(Lcom/android/camera/ui/RotateTextToast;)V

    iput-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mRunnable:Ljava/lang/Runnable;

    .line 57
    iput-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    .line 58
    iput p3, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    .line 59
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f07018e

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/RotateTextToast;->mInkOffset:I

    .line 60
    move-object p3, p1

    check-cast p3, Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 61
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00d7

    .line 62
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 63
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 66
    iget v1, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/16 v2, 0x31

    if-eqz v1, :cond_3

    const/16 v3, 0x5a

    if-eq v1, v3, :cond_2

    const/16 v3, 0xb4

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10e

    if-eq v1, v3, :cond_0

    .line 80
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/16 v1, 0x15

    .line 77
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 74
    :cond_1
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_2
    const/16 v1, 0x13

    .line 71
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 68
    :cond_3
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    const v1, 0x7f0902c9

    .line 82
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_4

    .line 84
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const v0, 0x7f0902cb

    .line 86
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mContainer:Landroid/widget/FrameLayout;

    .line 87
    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    const v0, 0x7f09022f

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    .line 88
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f070490

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 89
    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 90
    iget-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mText:Ljava/lang/String;

    .line 91
    iget-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 93
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 4

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasTopMargin:Z

    .line 46
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasDoubleTopMargin:Z

    .line 47
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasLowTopMargin:Z

    .line 48
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasOrientation:Z

    .line 49
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasFilterTopMargin:Z

    .line 50
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasProTopMargin:Z

    .line 137
    new-instance v0, Lcom/android/camera/ui/RotateTextToast$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/RotateTextToast$1;-><init>(Lcom/android/camera/ui/RotateTextToast;)V

    iput-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mRunnable:Ljava/lang/Runnable;

    .line 97
    iput-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    .line 98
    iput p3, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    .line 99
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f07018e

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/RotateTextToast;->mInkOffset:I

    .line 100
    move-object p3, p1

    check-cast p3, Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 101
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00d7

    .line 102
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 103
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 106
    iget v1, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/16 v2, 0x31

    if-eqz v1, :cond_3

    const/16 v3, 0x5a

    if-eq v1, v3, :cond_2

    const/16 v3, 0xb4

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10e

    if-eq v1, v3, :cond_0

    .line 120
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/16 v1, 0x30

    .line 117
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 114
    :cond_1
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    .line 111
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 108
    :cond_3
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    const v1, 0x7f0902c9

    .line 122
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_4

    .line 124
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const v0, 0x7f0902cb

    .line 126
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mContainer:Landroid/widget/FrameLayout;

    .line 127
    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    const v0, 0x7f09022f

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    .line 128
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f070490

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 129
    iget-object p3, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 130
    iput-object p2, p0, Lcom/android/camera/ui/RotateTextToast;->mText:Ljava/lang/String;

    .line 131
    iget-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/RotateTextToast;)Landroid/view/ViewGroup;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 180
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 181
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->fadeOut(Landroid/view/View;)V

    .line 182
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public changeRotateToastLayout()V
    .locals 3

    .line 413
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 414
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 415
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v2, p0, Lcom/android/camera/ui/RotateTextToast;->mInkOffset:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 416
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public destroyRotateToast()V
    .locals 1

    const/4 v0, 0x0

    .line 195
    iput-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    return-void
.end method

.method public hide()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 189
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 190
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public resetMargin()V
    .locals 6

    .line 348
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 351
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070401

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 352
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 353
    iget-object v3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 354
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ";scale = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";marginTopPortrait = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "RotateTextToast"

    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iget v2, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const/16 v5, 0x5a

    if-eq v2, v5, :cond_2

    const/16 v5, 0xb4

    if-eq v2, v5, :cond_1

    const/16 v3, 0x10e

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 v2, v1, 0x6

    .line 367
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 364
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 361
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 358
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 372
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setFilterTopMargin()V
    .locals 6

    .line 254
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 257
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 258
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 259
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 260
    iget-object v3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 261
    iget-object v4, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704a1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/2addr v3, v4

    .line 263
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ";scale = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";marginTopPortrait = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "RotateTextToast"

    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget v2, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const/16 v5, 0x5a

    if-eq v2, v5, :cond_2

    const/16 v5, 0xb4

    if-eq v2, v5, :cond_1

    const/16 v3, 0x10e

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 v2, v1, 0x6

    .line 276
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 273
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 270
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 267
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 281
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setProTopMargin()V
    .locals 6

    .line 284
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 287
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 288
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 289
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 290
    iget-object v3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 291
    iget-object v4, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704a1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/2addr v3, v4

    .line 293
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ";scale = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";marginTopPortrait = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "RotateTextToast"

    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    iget v2, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const/16 v5, 0x5a

    if-eq v2, v5, :cond_2

    const/16 v5, 0xb4

    if-eq v2, v5, :cond_1

    const/16 v3, 0x10e

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 v2, v1, 0x6

    .line 306
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 303
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 300
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 297
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 311
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTopMargin()V
    .locals 6

    .line 221
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 224
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 225
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 226
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 227
    iget-object v3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 228
    iget-object v4, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704a1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/2addr v3, v4

    .line 230
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ";scale = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";marginTopPortrait = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "RotateTextToast"

    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    iget v2, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const/16 v5, 0x5a

    if-eq v2, v5, :cond_2

    const/16 v5, 0xb4

    if-eq v2, v5, :cond_1

    const/16 v3, 0x10e

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 v2, v1, 0x6

    .line 243
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 240
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 237
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 234
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 249
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTopMargin(I)V
    .locals 6

    .line 314
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 317
    iget-object v1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 318
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 319
    iget-object v2, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 320
    iget-object v3, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v4, p1

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-ne p1, v4, :cond_0

    move v3, v5

    .line 324
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v4, 0x7f0704a1

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    add-int/2addr v3, p1

    .line 326
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "marginTop = "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ";scale = "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ";marginTopPortrait = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "RotateTextToast"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iget p1, p0, Lcom/android/camera/ui/RotateTextToast;->mOrientation:I

    if-eqz p1, :cond_4

    const/16 v2, 0x5a

    if-eq p1, v2, :cond_3

    const/16 v2, 0xb4

    if-eq p1, v2, :cond_2

    const/16 v2, 0x10e

    if-eq p1, v2, :cond_1

    goto :goto_0

    :cond_1
    mul-int/lit8 p1, v1, 0x6

    .line 339
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, p1, v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v3, v3, 0x2

    .line 336
    invoke-virtual {v0, v5, v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_3
    mul-int/lit8 p1, v1, 0x8

    .line 333
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, p1, v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 330
    :cond_4
    invoke-virtual {v0, v5, v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 344
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public show()V
    .locals 3

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    .line 150
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasOrientation:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 151
    iget v0, p0, Lcom/android/camera/ui/RotateTextToast;->mCurOrientation:I

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/RotateTextToast;->showAnimationToast(I)V

    goto :goto_0

    .line 153
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasTopMargin:Z

    if-eqz v0, :cond_1

    .line 154
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->setTopMargin()V

    .line 155
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextToast;->hasTopMargin:Z

    goto :goto_0

    .line 156
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasFilterTopMargin:Z

    if-eqz v0, :cond_2

    .line 157
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->setFilterTopMargin()V

    .line 158
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextToast;->hasFilterTopMargin:Z

    goto :goto_0

    .line 159
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasProTopMargin:Z

    if-eqz v0, :cond_3

    .line 160
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->setProTopMargin()V

    .line 161
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextToast;->hasProTopMargin:Z

    goto :goto_0

    .line 163
    :cond_3
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasDoubleTopMargin:Z

    if-eqz v0, :cond_4

    const/16 v0, 0x5a

    .line 164
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/RotateTextToast;->setTopMargin(I)V

    .line 165
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextToast;->hasDoubleTopMargin:Z

    goto :goto_0

    .line 166
    :cond_4
    iget-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasLowTopMargin:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x5

    .line 167
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/RotateTextToast;->setTopMargin(I)V

    .line 168
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextToast;->hasLowTopMargin:Z

    goto :goto_0

    .line 170
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ui/RotateTextToast;->resetMargin()V

    .line 173
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 175
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ui/RotateTextToast;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/RotateTextToast;->mRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public showAnimationToast(I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 376
    iget-object v2, v0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 377
    iget-object v3, v0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    .line 378
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    float-to-int v5, v2

    mul-int/lit8 v5, v5, 0xc

    int-to-float v5, v5

    .line 379
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 380
    iget-object v5, v0, Lcom/android/camera/ui/RotateTextToast;->mText:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v3, v5, v7, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v3

    float-to-int v3, v3

    .line 381
    new-instance v5, Landroid/view/animation/RotateAnimation;

    int-to-float v10, v1

    invoke-direct {v5, v10, v10}, Landroid/view/animation/RotateAnimation;-><init>(FF)V

    .line 382
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v6, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 385
    iget-object v8, v0, Lcom/android/camera/ui/RotateTextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0703ff

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v14

    .line 386
    div-int/lit8 v3, v3, 0x2

    rsub-int/lit8 v3, v3, 0xf

    const/16 v8, 0x10e

    if-ne v1, v8, :cond_0

    const/16 v1, 0x33

    .line 388
    iput v1, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 389
    invoke-virtual {v6, v3, v14, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 390
    new-instance v5, Landroid/view/animation/RotateAnimation;

    const/4 v11, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    const/4 v1, 0x0

    move-object v8, v5

    move v9, v10

    move v3, v14

    move v14, v1

    invoke-direct/range {v8 .. v14}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    goto :goto_0

    :cond_0
    const/16 v8, 0x5a

    if-ne v1, v8, :cond_1

    const/16 v1, 0x35

    .line 392
    iput v1, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 393
    invoke-virtual {v6, v7, v14, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 394
    new-instance v5, Landroid/view/animation/RotateAnimation;

    const/4 v11, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    const/4 v1, 0x0

    move-object v8, v5

    move v9, v10

    move v3, v14

    move v14, v1

    invoke-direct/range {v8 .. v14}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    goto :goto_0

    :cond_1
    move v3, v14

    .line 396
    :goto_0
    iget-object v1, v0, Lcom/android/camera/ui/RotateTextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x42340000    # 45.0f

    mul-float/2addr v6, v2

    float-to-int v6, v6

    add-int/2addr v6, v3

    const/high16 v8, 0x42480000    # 50.0f

    mul-float/2addr v2, v8

    float-to-int v2, v2

    add-int/2addr v2, v3

    .line 401
    invoke-virtual {v1, v7, v6, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 402
    iget-object v2, v0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v1, 0xa

    .line 404
    invoke-virtual {v5, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 405
    invoke-virtual {v5, v4}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 406
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 407
    invoke-virtual {v5, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 408
    iget-object v0, v0, Lcom/android/camera/ui/RotateTextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public useDoubleTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 203
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasDoubleTopMargin:Z

    return-void
.end method

.method public useFilterTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 215
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasFilterTopMargin:Z

    return-void
.end method

.method public useLowTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 206
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasLowTopMargin:Z

    return-void
.end method

.method public useOrientation(I)V
    .locals 1

    const/4 v0, 0x1

    .line 210
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasOrientation:Z

    .line 211
    iput p1, p0, Lcom/android/camera/ui/RotateTextToast;->mCurOrientation:I

    return-void
.end method

.method public useProTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 218
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasProTopMargin:Z

    return-void
.end method

.method public useTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 200
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextToast;->hasTopMargin:Z

    return-void
.end method
