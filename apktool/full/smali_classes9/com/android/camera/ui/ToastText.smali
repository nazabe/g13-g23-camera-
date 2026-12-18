.class public Lcom/android/camera/ui/ToastText;
.super Ljava/lang/Object;
.source "ToastText.java"


# static fields
.field private static final TOAST_DURATION:I = 0xbb8


# instance fields
.field private hasTopMargin:Z

.field private mActivity:Landroid/app/Activity;

.field private mHandler:Landroid/os/Handler;

.field private mInkOffset:I

.field private mLayoutRoot:Landroid/view/ViewGroup;

.field private mMessage:Landroid/widget/TextView;

.field private mOrientation:I

.field private final mRunnable:Ljava/lang/Runnable;

.field private mTitle:Landroid/widget/TextView;

.field public mToast:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/android/camera/ui/ToastText;->hasTopMargin:Z

    .line 91
    new-instance v0, Lcom/android/camera/ui/ToastText$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ToastText$1;-><init>(Lcom/android/camera/ui/ToastText;)V

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mRunnable:Ljava/lang/Runnable;

    .line 48
    iput-object p1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    .line 49
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/ToastText;->mInkOffset:I

    .line 50
    move-object v0, p1

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 51
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00eb

    .line 52
    iget-object v2, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 53
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v2, 0x7f09037b

    .line 56
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    const v1, 0x7f09037d

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mTitle:Landroid/widget/TextView;

    .line 61
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    const v1, 0x7f09037c

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mMessage:Landroid/widget/TextView;

    .line 62
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070490

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 64
    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 65
    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mMessage:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    .line 66
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/ToastText;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/android/camera/ui/ToastText;->hasTopMargin:Z

    .line 91
    new-instance v0, Lcom/android/camera/ui/ToastText$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ToastText$1;-><init>(Lcom/android/camera/ui/ToastText;)V

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mRunnable:Ljava/lang/Runnable;

    .line 70
    iput-object p1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    .line 71
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/ToastText;->mInkOffset:I

    .line 72
    move-object v0, p1

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    .line 73
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00eb

    .line 74
    iget-object v2, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 75
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v2, 0x7f09037b

    .line 78
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    const v1, 0x7f09037d

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mTitle:Landroid/widget/TextView;

    .line 83
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    const v1, 0x7f09037c

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mMessage:Landroid/widget/TextView;

    .line 84
    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070490

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 86
    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object p1, p0, Lcom/android/camera/ui/ToastText;->mMessage:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/ToastText;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/ToastText;)Landroid/view/ViewGroup;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    return-object p0
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/ToastText;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 117
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 118
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->fadeOut(Landroid/view/View;)V

    .line 119
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public changeRotateToastLayout()V
    .locals 3

    .line 173
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 175
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v2, p0, Lcom/android/camera/ui/ToastText;->mInkOffset:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 176
    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public destroyRotateToast()V
    .locals 1

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    return-void
.end method

.method public hide()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/ui/ToastText;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 125
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 126
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mLayoutRoot:Landroid/view/ViewGroup;

    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public resetMargin()V
    .locals 6

    .line 158
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 161
    iget-object v1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070401

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 162
    iget-object v2, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 163
    iget-object v3, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070091

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 164
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";scale = "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ";marginTopPortrait = "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ToastText"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v1, 0x31

    .line 168
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 169
    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTopMargin()V
    .locals 6

    .line 140
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 143
    iget-object v1, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 144
    iget-object v2, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070401

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 145
    iget-object v2, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 146
    iget-object v3, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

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

    .line 147
    iget-object v4, p0, Lcom/android/camera/ui/ToastText;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704a1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x14

    add-int/2addr v3, v4

    .line 149
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "marginTop = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";scale = "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ";marginTopPortrait = "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ToastText"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v1, 0x31

    .line 153
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 154
    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public show()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    .line 104
    iget-boolean v0, p0, Lcom/android/camera/ui/ToastText;->hasTopMargin:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/android/camera/ui/ToastText;->setTopMargin()V

    .line 106
    iput-boolean v1, p0, Lcom/android/camera/ui/ToastText;->hasTopMargin:Z

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/ToastText;->resetMargin()V

    .line 110
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mToast:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 112
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/ToastText;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/ToastText;->mRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public useTopMargin()V
    .locals 1

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lcom/android/camera/ui/ToastText;->hasTopMargin:Z

    return-void
.end method
