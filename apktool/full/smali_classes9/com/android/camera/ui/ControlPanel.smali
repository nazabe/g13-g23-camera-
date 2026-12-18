.class public Lcom/android/camera/ui/ControlPanel;
.super Landroid/widget/FrameLayout;
.source "ControlPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ControlPanel$MainHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_ControlPanel"


# instance fields
.field private firstLayout:Landroid/widget/LinearLayout;

.field private fiveLayout:Landroid/widget/LinearLayout;

.field private fourLayout:Landroid/widget/LinearLayout;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mBottom:I

.field private mCPView:Landroid/widget/LinearLayout;

.field private mControlPanelAnim:Landroid/view/animation/Animation;

.field private mControlPanelRootFrame:Landroid/widget/RelativeLayout;

.field private mControlPanelShowDelayedState:Z

.field private final mHandler:Landroid/os/Handler;

.field private mIsControlPanelShow:Z

.field private mLeft:I

.field private mMenuAnimator:Landroid/animation/AnimatorSet;

.field private final mOnClickListener:Landroid/view/View$OnClickListener;

.field private final mOnClickListener1:Landroid/view/View$OnClickListener;

.field private final mOnClickListener2:Landroid/view/View$OnClickListener;

.field private final mOnClickListener3:Landroid/view/View$OnClickListener;

.field private final mOnClickListener4:Landroid/view/View$OnClickListener;

.field private mPanelSettings:Landroid/widget/ImageButton;

.field private mRight:I

.field private mSlideBeans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;"
        }
    .end annotation
.end field

.field private final mStDelayedForLongPressFocus:Ljava/lang/Runnable;

.field private mStatusView:Landroid/widget/TextView;

.field private mStatusView1:Landroid/widget/TextView;

.field private mStatusView2:Landroid/widget/TextView;

.field private mStatusView3:Landroid/widget/TextView;

.field private mStatusView4:Landroid/widget/TextView;

.field private mTop:I

.field private secondLayout:Landroid/widget/LinearLayout;

.field private thirdLayout:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;)V"
        }
    .end annotation

    .line 94
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v0, Lcom/android/camera/ui/ControlPanel$MainHandler;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$MainHandler;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mHandler:Landroid/os/Handler;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    .line 86
    new-instance v0, Lcom/android/camera/ui/ControlPanel$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$1;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mStDelayedForLongPressFocus:Ljava/lang/Runnable;

    .line 528
    new-instance v0, Lcom/android/camera/ui/ControlPanel$6;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$6;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 544
    new-instance v0, Lcom/android/camera/ui/ControlPanel$7;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$7;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener1:Landroid/view/View$OnClickListener;

    .line 560
    new-instance v0, Lcom/android/camera/ui/ControlPanel$8;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$8;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener2:Landroid/view/View$OnClickListener;

    .line 576
    new-instance v0, Lcom/android/camera/ui/ControlPanel$9;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$9;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener3:Landroid/view/View$OnClickListener;

    .line 592
    new-instance v0, Lcom/android/camera/ui/ControlPanel$10;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$10;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener4:Landroid/view/View$OnClickListener;

    .line 95
    check-cast p1, Lcom/android/camera/CameraActivity;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    .line 96
    iput-object p2, p0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    .line 98
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getControlPanelRootView()Landroid/widget/RelativeLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f0900d5

    .line 101
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mCPView:Landroid/widget/LinearLayout;

    const/4 p2, 0x4

    .line 102
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 103
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mCPView:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 104
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f0900d4

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mPanelSettings:Landroid/widget/ImageButton;

    const/16 p2, 0x8

    .line 105
    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 106
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mPanelSettings:Landroid/widget/ImageButton;

    new-instance p2, Lcom/android/camera/ui/ControlPanel$2;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/ControlPanel$2;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f090148

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    .line 117
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f0902e9

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    .line 118
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f09036f

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    .line 119
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f09015b

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    .line 120
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelRootFrame:Landroid/widget/RelativeLayout;

    const p2, 0x7f09014f

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    .line 121
    invoke-direct {p0}, Lcom/android/camera/ui/ControlPanel;->initView()V

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/ui/ControlPanel;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelShowDelayedState:Z

    return p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/android/camera/ui/ControlPanel;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;Lcom/android/camera/ui/SlideBean;Landroid/widget/TextView;I)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/camera/ui/ControlPanel;->clickHandler(Landroid/widget/LinearLayout;Lcom/android/camera/ui/SlideBean;Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStatusView1:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStatusView2:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStatusView3:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/ControlPanel;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/camera/ui/ControlPanel;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStatusView4:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/ControlPanel;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/ControlPanel;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mCPView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/android/camera/ui/ControlPanel;->showMenu(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mPanelSettings:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/ControlPanel;)Ljava/lang/Runnable;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStDelayedForLongPressFocus:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ui/ControlPanel;)Landroid/os/Handler;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/android/camera/ui/ControlPanel;->hideMenu(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private clickHandler(Landroid/widget/LinearLayout;Lcom/android/camera/ui/SlideBean;Landroid/widget/TextView;I)V
    .locals 6

    .line 609
    invoke-virtual {p2, p4}, Lcom/android/camera/ui/SlideBean;->setCurrentIndex(I)V

    .line 610
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getEntry()Ljava/lang/String;

    move-result-object v0

    .line 611
    iget-object v1, p0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    .line 612
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_photo_aspect_ratio_key"

    if-eq v2, v3, :cond_2

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_video_aspect_ratio_key"

    if-eq v2, v3, :cond_2

    .line 613
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_hdr_key"

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 615
    :cond_0
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_timer_key"

    if-ne v2, v3, :cond_1

    .line 616
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result v1

    goto :goto_1

    .line 617
    :cond_1
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_video_flashmode_key"

    if-ne v2, v3, :cond_3

    .line 618
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v2

    if-ne v1, v2, :cond_3

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v1

    goto :goto_1

    .line 614
    :cond_2
    :goto_0
    invoke-static {v1}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v1

    .line 620
    :cond_3
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mOnClickListener  index = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "; key = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; nextValue = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getEntryValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; cameraId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_ControlPanel"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 622
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0602f2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 623
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    const/4 v0, 0x0

    move v2, v0

    :goto_2
    if-ge v2, p3, :cond_5

    .line 625
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-ne v2, p4, :cond_4

    .line 627
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f080231

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, -0x1000000

    .line 628
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_3

    .line 630
    :cond_4
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    const/4 v4, -0x1

    .line 631
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 634
    :cond_5
    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getNeedCameraId()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 635
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getEntryValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto :goto_4

    .line 637
    :cond_6
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/android/camera/ui/SlideBean;->getEntryValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :goto_4
    return-void
.end method

.method private createItemHideAnimation(Landroid/view/View;II)Landroid/animation/Animator;
    .locals 6

    const/4 p0, 0x2

    new-array v0, p0, [F

    .line 431
    fill-array-data v0, :array_0

    const-string v1, "alpha"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 432
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    sub-int v2, p3, p2

    int-to-float v2, v2

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v3

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v1, 0x1f4

    .line 433
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 435
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    mul-int/lit8 v4, v4, -0x1

    mul-int/lit8 p3, p3, 0x3

    mul-int/lit8 v5, p2, 0x2

    sub-int/2addr p3, v5

    mul-int/2addr v4, p3

    new-array p0, p0, [F

    const/4 p3, 0x0

    const/4 v5, 0x0

    aput v5, p0, p3

    const/4 p3, 0x1

    int-to-float v4, v4

    aput v4, p0, p3

    const-string p3, "translationY"

    .line 437
    invoke-static {p1, p3, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 438
    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    int-to-float p1, p2

    mul-float/2addr p1, v3

    const/high16 p2, 0x3f800000    # 1.0f

    add-float/2addr p1, p2

    .line 440
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2, p1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {p0, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 442
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 443
    filled-new-array {v0, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object p1

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private createItemShowAnimation(Landroid/view/View;II)Landroid/animation/Animator;
    .locals 5

    const/4 p0, 0x2

    new-array v0, p0, [F

    .line 414
    fill-array-data v0, :array_0

    const-string v1, "alpha"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 415
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    sub-int v2, p3, p2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-direct {v1, v2}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v1, 0x1f4

    .line 416
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 418
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    mul-int/lit8 v3, v3, -0x1

    mul-int/lit8 p3, p3, 0x3

    mul-int/lit8 v4, p2, 0x2

    sub-int/2addr p3, v4

    mul-int/2addr v3, p3

    new-array p0, p0, [F

    const/4 p3, 0x0

    int-to-float v3, v3

    aput v3, p0, p3

    const/4 p3, 0x1

    const/4 v3, 0x0

    aput v3, p0, p3

    const-string p3, "translationY"

    .line 420
    invoke-static {p1, p3, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 421
    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    int-to-float p1, p2

    const p2, 0x3dcccccd    # 0.1f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    add-float/2addr p1, p2

    .line 423
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2, p1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p0, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 425
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 426
    filled-new-array {v0, p0}, [Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object p1

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private hideMenu(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 357
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 358
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    .line 361
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v2, v0, :cond_2

    .line 365
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-lez v3, :cond_5

    .line 371
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v5, v1

    :goto_1
    if-ge v1, v0, :cond_4

    .line 374
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 375
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v4, :cond_3

    .line 376
    invoke-direct {p0, v6, v5, v3}, Lcom/android/camera/ui/ControlPanel;->createItemHideAnimation(Landroid/view/View;II)Landroid/animation/Animator;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 381
    :cond_4
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    .line 382
    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 383
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    new-instance v1, Lcom/android/camera/ui/ControlPanel$4;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/ui/ControlPanel$4;-><init>(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 407
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_2

    :cond_5
    const/4 p0, 0x4

    .line 409
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method private initView()V
    .locals 16

    move-object/from16 v0, p0

    .line 130
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    if-eqz v1, :cond_18

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 134
    :cond_0
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v1, :cond_1

    .line 135
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 137
    :cond_1
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 138
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 140
    :cond_2
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_3

    .line 141
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 143
    :cond_3
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_4

    .line 144
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 146
    :cond_4
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_5

    .line 147
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 149
    :cond_5
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    .line 150
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "control_panel_alpha"

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    const/4 v1, 0x0

    move v3, v4

    move v5, v3

    .line 151
    :goto_0
    iget-object v6, v0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-ge v3, v6, :cond_17

    .line 152
    iget-object v6, v0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/camera/ui/SlideBean;

    .line 153
    invoke-virtual {v6}, Lcom/android/camera/ui/SlideBean;->getName()Ljava/lang/String;

    move-result-object v8

    .line 154
    invoke-virtual {v6}, Lcom/android/camera/ui/SlideBean;->getEntry()Ljava/lang/String;

    move-result-object v9

    .line 155
    invoke-virtual {v6}, Lcom/android/camera/ui/SlideBean;->getImages()[I

    move-result-object v10

    .line 156
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41400000    # 12.0f

    .line 158
    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f060312

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getColor(I)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const v14, 0x7f0602f2

    const v15, 0x7f080230

    const/4 v2, 0x1

    if-nez v3, :cond_6

    .line 161
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    const v12, 0x7f0901bb

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 162
    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    const v13, 0x7f0901c2

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 163
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 164
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 165
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 166
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    .line 167
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 169
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->firstLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    move-object v1, v12

    goto/16 :goto_2

    :cond_6
    if-ne v3, v2, :cond_7

    .line 175
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    const v12, 0x7f0901bc

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 176
    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    const v13, 0x7f0901c3

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 177
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 178
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 179
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 180
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView1:Landroid/widget/TextView;

    .line 181
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView1:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 183
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView1:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView1:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->secondLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    :cond_7
    if-ne v3, v7, :cond_8

    .line 189
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    const v12, 0x7f0901bd

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 190
    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    const v13, 0x7f0901c4

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 191
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 192
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 193
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView2:Landroid/widget/TextView;

    .line 195
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView2:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 197
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView2:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView2:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->thirdLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_1

    :cond_8
    const/4 v12, 0x3

    if-ne v3, v12, :cond_9

    .line 203
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    const v12, 0x7f0901be

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 204
    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    const v13, 0x7f0901c5

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 205
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 206
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 207
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 208
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView3:Landroid/widget/TextView;

    .line 209
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView3:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 211
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView3:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView3:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fourLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_1

    :cond_9
    const/4 v12, 0x4

    if-ne v3, v12, :cond_a

    .line 217
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    const v12, 0x7f0901bf

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 218
    iget-object v12, v0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    const v13, 0x7f0901c6

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 219
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 220
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 221
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView4:Landroid/widget/TextView;

    .line 223
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView4:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 225
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView4:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 226
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 227
    iget-object v8, v0, Lcom/android/camera/ui/ControlPanel;->mStatusView4:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->fiveLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_1

    .line 233
    :cond_a
    :goto_2
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 234
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v9}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v11, 0x7f0700c9

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 235
    iget-object v9, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v9}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 236
    iget-boolean v9, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    const/16 v11, 0x82

    if-nez v9, :cond_b

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_b
    move v9, v4

    .line 239
    :goto_3
    array-length v12, v10

    if-ge v9, v12, :cond_16

    .line 240
    new-instance v12, Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v12, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 241
    aget v13, v10, v9

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setId(I)V

    .line 242
    aget v13, v10, v9

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 243
    invoke-virtual {v6}, Lcom/android/camera/ui/SlideBean;->getCurrentIndex()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-ne v9, v13, :cond_c

    .line 244
    invoke-virtual/range {p0 .. p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const v14, 0x7f080231

    invoke-virtual {v13, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v13, -0x1000000

    .line 246
    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 247
    iget-boolean v13, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-nez v13, :cond_c

    invoke-virtual {v12}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 249
    :cond_c
    iget-boolean v13, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-nez v13, :cond_d

    invoke-virtual {v12, v11}, Landroid/widget/ImageView;->setImageAlpha(I)V

    :cond_d
    if-nez v3, :cond_10

    .line 251
    iget-boolean v13, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-eqz v13, :cond_e

    iget-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    :goto_4
    const/4 v13, 0x3

    :cond_f
    :goto_5
    const/4 v14, 0x4

    goto :goto_6

    :cond_10
    if-ne v3, v2, :cond_11

    .line 253
    iget-boolean v13, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-eqz v13, :cond_e

    iget-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener1:Landroid/view/View$OnClickListener;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    :cond_11
    if-ne v3, v7, :cond_12

    .line 255
    iget-boolean v13, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-eqz v13, :cond_e

    iget-object v13, v0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener2:Landroid/view/View$OnClickListener;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    :cond_12
    const/4 v13, 0x3

    if-ne v3, v13, :cond_13

    .line 257
    iget-boolean v14, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-eqz v14, :cond_f

    iget-object v14, v0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener3:Landroid/view/View$OnClickListener;

    invoke-virtual {v12, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_5

    :cond_13
    const/4 v14, 0x4

    if-ne v3, v14, :cond_14

    .line 259
    iget-boolean v15, v6, Lcom/android/camera/ui/SlideBean;->mEnabled:Z

    if-eqz v15, :cond_14

    iget-object v15, v0, Lcom/android/camera/ui/ControlPanel;->mOnClickListener4:Landroid/view/View$OnClickListener;

    invoke-virtual {v12, v15}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    :cond_14
    :goto_6
    invoke-virtual {v6}, Lcom/android/camera/ui/SlideBean;->getHideIndex()I

    move-result v15

    if-ne v9, v15, :cond_15

    const/16 v15, 0x8

    .line 262
    invoke-virtual {v12, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_7

    :cond_15
    const/16 v15, 0x8

    .line 264
    :goto_7
    invoke-virtual {v1, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    :cond_16
    const/16 v15, 0x8

    add-int/lit8 v3, v3, 0x1

    move v2, v15

    goto/16 :goto_0

    .line 267
    :cond_17
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700cb

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    mul-int/2addr v1, v7

    iput v1, v0, Lcom/android/camera/ui/ControlPanel;->mLeft:I

    .line 268
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v1

    iget-object v3, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int/2addr v2, v7

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/android/camera/ui/ControlPanel;->mRight:I

    .line 269
    iget-object v1, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result v1

    iget-object v2, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0700c4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/android/camera/ui/ControlPanel;->mBottom:I

    .line 270
    iget-object v2, v0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0700ca

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int/2addr v5, v2

    sub-int/2addr v1, v5

    iput v1, v0, Lcom/android/camera/ui/ControlPanel;->mTop:I

    :cond_18
    :goto_8
    return-void
.end method

.method private showMenu(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 303
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 304
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    :cond_0
    const/4 v0, 0x0

    .line 306
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 308
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v2, v1, :cond_2

    .line 312
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 317
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-lez v3, :cond_5

    move v5, v0

    :goto_1
    if-ge v0, v1, :cond_4

    .line 321
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 322
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v4, :cond_3

    .line 323
    invoke-direct {p0, v6, v5, v3}, Lcom/android/camera/ui/ControlPanel;->createItemShowAnimation(Landroid/view/View;II)Landroid/animation/Animator;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 328
    :cond_4
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    .line 329
    invoke-virtual {p1, v2}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 330
    iget-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    new-instance v0, Lcom/android/camera/ui/ControlPanel$3;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/ControlPanel$3;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 352
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mMenuAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    :cond_5
    return-void
.end method


# virtual methods
.method public getCurrentBottom()I
    .locals 0

    .line 510
    iget p0, p0, Lcom/android/camera/ui/ControlPanel;->mBottom:I

    return p0
.end method

.method public getCurrentLeft()I
    .locals 0

    .line 498
    iget p0, p0, Lcom/android/camera/ui/ControlPanel;->mLeft:I

    return p0
.end method

.method public getCurrentRight()I
    .locals 0

    .line 502
    iget p0, p0, Lcom/android/camera/ui/ControlPanel;->mRight:I

    return p0
.end method

.method public getCurrentTop()I
    .locals 0

    .line 506
    iget p0, p0, Lcom/android/camera/ui/ControlPanel;->mTop:I

    return p0
.end method

.method public hideControlPanel()V
    .locals 3

    .line 281
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mCPView:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/ControlPanel;->slideDown(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 282
    iput-boolean v0, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    .line 283
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStDelayedForLongPressFocus:Ljava/lang/Runnable;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public isControlPanelShow()Z
    .locals 0

    .line 291
    iget-boolean p0, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    return p0
.end method

.method public isControlPanelShowInDelayedState()Z
    .locals 0

    .line 287
    iget-boolean p0, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelShowDelayedState:Z

    return p0
.end method

.method public isTouchingCtrlPanelSetting(II)Z
    .locals 1

    .line 295
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mPanelSettings:Landroid/widget/ImageButton;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageButton;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x226

    if-le p1, p0, :cond_0

    const/16 p0, 0x29e

    if-ge p1, p0, :cond_0

    const/16 p0, 0x3c

    if-le p2, p0, :cond_0

    const/16 p0, 0xb0

    if-ge p2, p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public onSlideViewButtonClick()Z
    .locals 2

    .line 474
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/ui/ControlPanel$5;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/ControlPanel$5;-><init>(Lcom/android/camera/ui/ControlPanel;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 494
    iget-boolean p0, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public showControlPanel()V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mCPView:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/ControlPanel;->slideUp(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 275
    iput-boolean v0, p0, Lcom/android/camera/ui/ControlPanel;->mIsControlPanelShow:Z

    .line 276
    iput-boolean v0, p0, Lcom/android/camera/ui/ControlPanel;->mControlPanelShowDelayedState:Z

    .line 277
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel;->mStDelayedForLongPressFocus:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public slideDown(Landroid/view/View;)V
    .locals 2

    .line 462
    new-instance p0, Landroid/view/animation/TranslateAnimation;

    .line 466
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v1, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 v0, 0x1f4

    .line 467
    invoke-virtual {p0, v0, v1}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 v0, 0x1

    .line 468
    invoke-virtual {p0, v0}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 469
    invoke-virtual {p1, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    const/16 p0, 0x8

    .line 470
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public slideUp(Landroid/view/View;)V
    .locals 3

    const/4 p0, 0x0

    .line 449
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 450
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .line 453
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 v1, 0x1f4

    .line 455
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 456
    invoke-virtual {v0, p0}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 457
    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public updateControlPanel(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;)V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    .line 126
    invoke-direct {p0}, Lcom/android/camera/ui/ControlPanel;->initView()V

    return-void
.end method

.method public updateSliderBeans(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SlideBean;",
            ">;)V"
        }
    .end annotation

    .line 514
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel;->mSlideBeans:Ljava/util/List;

    .line 515
    invoke-direct {p0}, Lcom/android/camera/ui/ControlPanel;->initView()V

    return-void
.end method
