.class public Lcom/android/camera/ui/TextToast;
.super Ljava/lang/Object;
.source "TextToast.java"


# static fields
.field private static final TOAST_DURATION:I = 0x1388


# instance fields
.field private hasTopMargin:Z

.field private mActivity:Landroid/app/Activity;

.field private mContainer:Landroid/widget/FrameLayout;

.field private mHandler:Landroid/os/Handler;

.field private mInkOffset:I

.field private mLayoutRoot:Landroid/view/ViewGroup;

.field private mOrientation:I

.field private final mRunnable:Ljava/lang/Runnable;

.field public mToast:Landroid/widget/FrameLayout;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/ui/TextToast;->hasTopMargin:Z

    .line 124
    new-instance v0, Lcom/android/camera/ui/TextToast$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/TextToast$1;-><init>(Lcom/android/camera/ui/TextToast;)V

    iput-object v0, p0, Lcom/android/camera/ui/TextToast;->mRunnable:Ljava/lang/Runnable;

    .line 47
    iput-object p1, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    .line 48
    iput p3, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

    .line 49
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f07018e

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/TextToast;->mInkOffset:I

    .line 50
    move-object p3, p1

    check-cast p3, Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 51
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00e8

    .line 52
    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 53
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 56
    iget v1, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

    const/16 v2, 0x31

    if-eqz v1, :cond_3

    const/16 v3, 0x5a

    if-eq v1, v3, :cond_2

    const/16 v3, 0xb4

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10e

    if-eq v1, v3, :cond_0

    .line 70
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/16 v1, 0x15

    .line 67
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 64
    :cond_1
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_2
    const/16 v1, 0x13

    .line 61
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 58
    :cond_3
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    const v1, 0x7f0902ca

    .line 72
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_4

    .line 74
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const v0, 0x7f0902cb

    .line 76
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->mContainer:Landroid/widget/FrameLayout;

    .line 77
    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    const v0, 0x7f09022f

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    .line 78
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f070490

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 79
    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 80
    iget-object p1, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 82
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TextToast;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 4

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/camera/ui/TextToast;->hasTopMargin:Z

    .line 124
    new-instance v0, Lcom/android/camera/ui/TextToast$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/TextToast$1;-><init>(Lcom/android/camera/ui/TextToast;)V

    iput-object v0, p0, Lcom/android/camera/ui/TextToast;->mRunnable:Ljava/lang/Runnable;

    .line 86
    iput-object p1, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    .line 87
    iput p3, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

    .line 88
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f07018e

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/TextToast;->mInkOffset:I

    .line 89
    move-object p3, p1

    check-cast p3, Lcom/android/camera/CameraActivity;

    invoke-virtual {p3}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 90
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00e8

    .line 91
    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 92
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 95
    iget v1, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

    const/16 v2, 0x31

    if-eqz v1, :cond_3

    const/16 v3, 0x5a

    if-eq v1, v3, :cond_2

    const/16 v3, 0xb4

    if-eq v1, v3, :cond_1

    const/16 v3, 0x10e

    if-eq v1, v3, :cond_0

    .line 109
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/16 v1, 0x30

    .line 106
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 103
    :cond_1
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    .line 100
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    .line 97
    :cond_3
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    const v1, 0x7f0902ca

    .line 111
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_4

    .line 113
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const v0, 0x7f0902cb

    .line 115
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->mContainer:Landroid/widget/FrameLayout;

    .line 116
    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    const v0, 0x7f09022f

    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    .line 117
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f070490

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 118
    iget-object p3, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 119
    iget-object p1, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/TextToast;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/TextToast;)Landroid/view/ViewGroup;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 150
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 151
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->fadeOut(Landroid/view/View;)V

    .line 152
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public changeRotateToastLayout()V
    .locals 3

    .line 233
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 235
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v2, p0, Lcom/android/camera/ui/TextToast;->mInkOffset:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 236
    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public destroyRotateToast()V
    .locals 1

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    return-void
.end method

.method public hide()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 158
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 159
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 160
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public resetMargin()V
    .locals 6

    .line 205
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 208
    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070401

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 209
    iget-object v2, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 210
    iget-object v3, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 211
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

    .line 212
    iget v2, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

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

    .line 224
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 221
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 218
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 215
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 229
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTopMargin()V
    .locals 6

    .line 173
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 176
    iget-object v1, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 177
    iget-object v2, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 178
    iget-object v2, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 179
    iget-object v3, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x14

    .line 180
    iget-object v4, p0, Lcom/android/camera/ui/TextToast;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704a1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x14

    add-int/2addr v3, v4

    .line 182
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

    .line 183
    iget v2, p0, Lcom/android/camera/ui/TextToast;->mOrientation:I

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

    .line 195
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v3, v3, 0x2

    .line 192
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    :cond_2
    mul-int/lit8 v2, v1, 0x8

    .line 189
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v2, v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_0

    .line 186
    :cond_3
    invoke-virtual {v0, v4, v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 201
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->tv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public show()V
    .locals 3

    .line 136
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    .line 137
    iget-boolean v0, p0, Lcom/android/camera/ui/TextToast;->hasTopMargin:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lcom/android/camera/ui/TextToast;->setTopMargin()V

    .line 139
    iput-boolean v1, p0, Lcom/android/camera/ui/TextToast;->hasTopMargin:Z

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/TextToast;->resetMargin()V

    .line 143
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mToast:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/TextToast;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/TextToast;->mRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public useTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lcom/android/camera/ui/TextToast;->hasTopMargin:Z

    return-void
.end method
