.class public Lcom/android/camera/ui/SeekBarControlUI;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Lcom/android/camera/ui/OnSelectorItemClickListener;


# static fields
.field private static final ANIM_DURATION:I = 0xe6

.field private static final TAG:Ljava/lang/String; = "CAM_SeekBarControlUI"


# instance fields
.field public buttonFrameLayout:Landroid/widget/FrameLayout;

.field public closeModule:Landroid/widget/TextView;

.field public closeView:Landroid/view/View;

.field public close_FrontBoken_module:Landroid/widget/TextView;

.field public divider:Landroid/view/View;

.field public divider2:Landroid/view/View;

.field public exposureTime:Landroid/widget/TextView;

.field public key:Ljava/lang/String;

.field public lightEffectSelectorAdapter:Lcom/android/camera/ui/LightEffectSelectorAdapter;

.field public listBlurKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field public listKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field public listKeyLightEffect:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field public mActivity:Lcom/android/camera/CameraActivity;

.field public mBeautySeekBar:Landroid/widget/SeekBar;

.field public mBeautySeekBarLayout:Landroid/widget/LinearLayout;

.field public mBeautySelectorAdapter:Lcom/android/camera/ui/BeautySelectorAdapter;

.field public mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

.field public mFiletBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

.field public mFrontBokenBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

.field public mGoogleLensBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

.field private final mHandler:Landroid/os/Handler;

.field public mLightEffectBtn:Lcom/android/camera/ui/RotateImageView;

.field public mLongExpBtn:Lcom/android/camera/ui/RotateButton;

.field public mSeekBarControlUI:Landroid/widget/LinearLayout;

.field private mSeekbarType:I

.field public mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

.field public markValue:[Ljava/lang/String;

.field public maxBeautyValue:Landroid/widget/TextView;

.field public minBeautyValue:Landroid/widget/TextView;

.field public parent:Landroid/view/View;

.field public seekBar:Landroid/widget/SeekBar;

.field public seekBarFrameLayout:Landroid/widget/FrameLayout;

.field public seekBarMark:Landroid/widget/LinearLayout;

.field public selectorAdapter:Lcom/android/camera/ui/SelectorAdapter;

.field public selectorKey:Ljava/lang/String;

.field public selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field private selectorRecyclerContainer:Landroid/widget/LinearLayout;

.field public showSeekBar:Z

.field public showSelector:Z

.field public view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/CameraActivity;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;)V"
        }
    .end annotation

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listBlurKey:Ljava/util/List;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKeyLightEffect:Ljava/util/List;

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mHandler:Landroid/os/Handler;

    .line 109
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 110
    iput-object p2, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    const/4 p1, 0x1

    .line 111
    iput p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekbarType:I

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Ljava/util/List;Ljava/util/List;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/CameraActivity;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listBlurKey:Ljava/util/List;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKeyLightEffect:Ljava/util/List;

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekbarType:I

    .line 97
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 98
    iput-object p3, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    .line 99
    iput-object p2, p0, Lcom/android/camera/ui/SeekBarControlUI;->listBlurKey:Ljava/util/List;

    .line 100
    iput-object p4, p0, Lcom/android/camera/ui/SeekBarControlUI;->markValue:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Ljava/util/List;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/CameraActivity;",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listBlurKey:Ljava/util/List;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKeyLightEffect:Ljava/util/List;

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekbarType:I

    .line 104
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 105
    iput-object p2, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    .line 106
    iput-object p3, p0, Lcom/android/camera/ui/SeekBarControlUI;->markValue:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/android/camera/ui/SeekBarControlUI;->loadView()V

    return-void
.end method

.method private loadView()V
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 132
    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v1

    const v2, 0x7f0c00da

    .line 131
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->parent:Landroid/view/View;

    const v1, 0x7f0903b0

    .line 133
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    .line 134
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->parent:Landroid/view/View;

    const v1, 0x7f0900c2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeView:Landroid/view/View;

    .line 136
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f0902ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    .line 137
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090092

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->buttonFrameLayout:Landroid/widget/FrameLayout;

    .line 138
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f0900c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeModule:Landroid/widget/TextView;

    .line 139
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeView:Landroid/view/View;

    const v1, 0x7f0900bf

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->close_FrontBoken_module:Landroid/widget/TextView;

    .line 140
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090137

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    .line 141
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090138

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/BackgroundRotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    .line 142
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f09016a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/BackgroundRotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mGoogleLensBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    .line 143
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090144

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/BackgroundRotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFiletBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    .line 144
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f09015d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/BackgroundRotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFrontBokenBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    .line 145
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090372

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/BackgroundRotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    .line 146
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f0901ca

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateButton;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLongExpBtn:Lcom/android/camera/ui/RotateButton;

    .line 147
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    const v1, 0x7f090081

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/RotateImageView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLightEffectBtn:Lcom/android/camera/ui/RotateImageView;

    .line 148
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_front_boken_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    .line 149
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->close_FrontBoken_module:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f12011c

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_beauty_skin_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 152
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    .line 154
    iget v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekbarType:I

    if-ne v0, v1, :cond_1

    .line 155
    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->initBeautySeekBarUI()V

    goto :goto_1

    .line 157
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->initSeekBarUI()V

    .line 159
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->initSelectorUI()V

    .line 161
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mGoogleLensBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$2;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$2;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFiletBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$3;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$3;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$4;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$4;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFrontBokenBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$5;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$5;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$6;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$6;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLightEffectBtn:Lcom/android/camera/ui/RotateImageView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$7;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$7;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLongExpBtn:Lcom/android/camera/ui/RotateButton;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$8;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$8;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeModule:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$9;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$9;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->close_FrontBoken_module:Landroid/widget/TextView;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$10;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$10;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getBeautySeekBar()Landroid/widget/SeekBar;
    .locals 0

    .line 841
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method public getCloseModuleTx()Landroid/widget/TextView;
    .locals 0

    .line 829
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeModule:Landroid/widget/TextView;

    return-object p0
.end method

.method public getExposureTime()Landroid/widget/TextView;
    .locals 0

    .line 833
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    return-object p0
.end method

.method public getFaceBeautyBtn()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 810
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    return-object p0
.end method

.method public getFilterBtn()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 818
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFiletBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    return-object p0
.end method

.method public getFrontBokenBtn()Lcom/android/camera/ui/BackgroundRotateImageView;
    .locals 0

    .line 825
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFrontBokenBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    return-object p0
.end method

.method public getGoogleLensBtn()Lcom/android/camera/ui/RotateImageView;
    .locals 0

    .line 814
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mGoogleLensBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    .line 845
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getLongExpBtn()Lcom/android/camera/ui/RotateButton;
    .locals 0

    .line 822
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLongExpBtn:Lcom/android/camera/ui/RotateButton;

    return-object p0
.end method

.method public getPositionByKey(Ljava/lang/String;)I
    .locals 4

    .line 739
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "pref_camera2_slender_face_key"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move v3, v0

    goto :goto_0

    :sswitch_1
    const-string p0, "pref_camera2_enlarge_eye_key"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v3, v1

    goto :goto_0

    :sswitch_2
    const-string p0, "pref_camera2_beauty_skin_key"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    packed-switch v3, :pswitch_data_0

    return v2

    :pswitch_0
    const/4 p0, 0x3

    return p0

    :pswitch_1
    return v0

    :pswitch_2
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68be3bae -> :sswitch_2
        0x1dd98796 -> :sswitch_1
        0x709cf29b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getSeekBar()Landroid/widget/SeekBar;
    .locals 0

    .line 837
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method public getSeekBarControlVisibility()Z
    .locals 1

    .line 700
    invoke-virtual {p0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBarUIVisibility()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public getSeekBarUIVisibility()Z
    .locals 0

    .line 757
    iget-boolean p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    return p0
.end method

.method public hideWithAnim(I)V
    .locals 13

    .line 401
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070412

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 402
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070196

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    .line 403
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne p1, v5, :cond_1

    add-float/2addr v0, v1

    .line 409
    iget-boolean v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-nez v2, :cond_0

    move v0, v1

    .line 411
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 412
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    goto :goto_0

    :cond_1
    if-ne p1, v4, :cond_2

    add-float/2addr v0, v2

    goto :goto_0

    :cond_2
    if-ne p1, v3, :cond_3

    move v0, v1

    :cond_3
    :goto_0
    new-array v1, v4, [F

    const/4 v2, 0x0

    const/4 v6, 0x0

    aput v6, v1, v2

    aput v0, v1, v5

    const-string v7, "translationY"

    .line 421
    invoke-static {v7, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 422
    iget-object v8, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    filled-new-array {v1}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    new-array v8, v4, [F

    aput v6, v8, v2

    aput v0, v8, v5

    .line 424
    invoke-static {v7, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    .line 425
    iget-object v9, p0, Lcom/android/camera/ui/SeekBarControlUI;->buttonFrameLayout:Landroid/widget/FrameLayout;

    filled-new-array {v8}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v8

    new-array v9, v4, [F

    aput v6, v9, v2

    aput v0, v9, v5

    .line 427
    invoke-static {v7, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    .line 428
    iget-object v10, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    filled-new-array {v9}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v9

    new-array v10, v4, [F

    neg-float v11, v0

    aput v11, v10, v2

    aput v6, v10, v5

    .line 430
    invoke-static {v7, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    new-array v12, v4, [F

    aput v11, v12, v2

    aput v6, v12, v5

    .line 431
    invoke-static {v7, v12}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v11

    if-ne p1, v4, :cond_4

    .line 432
    iget-object v12, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v12}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v12

    iget-object v12, v12, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    invoke-virtual {v12}, Landroid/widget/TextView;->getTranslationY()F

    move-result v12

    cmpl-float v12, v12, v6

    if-nez v12, :cond_4

    new-array v10, v4, [F

    aput v6, v10, v2

    aput v0, v10, v5

    .line 433
    invoke-static {v7, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    :cond_4
    if-ne p1, v4, :cond_5

    .line 435
    iget-object v12, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v12}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v12

    iget-object v12, v12, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v12}, Landroid/widget/HorizontalScrollView;->getTranslationY()F

    move-result v12

    cmpl-float v12, v12, v6

    if-nez v12, :cond_5

    new-array v11, v4, [F

    aput v6, v11, v2

    aput v0, v11, v5

    .line 436
    invoke-static {v7, v11}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v11

    .line 438
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    filled-new-array {v10}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 439
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    filled-new-array {v11}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 440
    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    if-eq p1, v5, :cond_8

    if-ne p1, v3, :cond_6

    goto :goto_1

    :cond_6
    if-ne p1, v4, :cond_7

    .line 445
    filled-new-array {v1, v8, v0, v9}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 446
    filled-new-array {v1, v8, v2, v9}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_2

    .line 448
    :cond_7
    filled-new-array {v1, v8}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_2

    .line 442
    :cond_8
    :goto_1
    filled-new-array {v1, v8, v0}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 443
    filled-new-array {v1, v8, v2}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :goto_2
    const-wide/16 v0, 0x12c

    .line 450
    invoke-virtual {v6, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 451
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 452
    new-instance p1, Lcom/android/camera/ui/SeekBarControlUI$12;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/SeekBarControlUI$12;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 479
    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public initBeautySeekBarUI()V
    .locals 2

    .line 527
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f09007a

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBarLayout:Landroid/widget/LinearLayout;

    .line 528
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902eb

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBar:Landroid/widget/SeekBar;

    .line 531
    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$13;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$13;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public initSeekBarUI()V
    .locals 3

    .line 575
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902ef

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBarFrameLayout:Landroid/widget/FrameLayout;

    .line 576
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902ea

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    .line 577
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->markValue:[Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 578
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    const-string v1, "s"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 579
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 580
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 582
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBar:Landroid/widget/SeekBar;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$14;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$14;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 626
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902ed

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->seekBarMark:Landroid/widget/LinearLayout;

    .line 627
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-void
.end method

.method public initSelectorUI()V
    .locals 4

    .line 646
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f09010c

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->divider:Landroid/view/View;

    .line 647
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f09010d

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->divider2:Landroid/view/View;

    .line 648
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902f5

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 649
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const v1, 0x7f0902f6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecyclerContainer:Landroid/widget/LinearLayout;

    .line 650
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 651
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 652
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 653
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    .line 654
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v1, 0x7f0800f3

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 655
    new-instance v1, Lcom/android/camera/ui/SimpleDividerItemDecoration;

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x5

    invoke-direct {v1, v2, v0, v3}, Lcom/android/camera/ui/SimpleDividerItemDecoration;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;I)V

    .line 657
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 659
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    if-nez v0, :cond_1

    .line 660
    new-instance v0, Lcom/android/camera/ui/BeautySelectorAdapter;

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/ui/BeautySelectorAdapter;-><init>(Ljava/util/List;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySelectorAdapter:Lcom/android/camera/ui/BeautySelectorAdapter;

    .line 661
    invoke-virtual {v0, p0}, Lcom/android/camera/ui/BeautySelectorAdapter;->setOnSelectorItemClickListener(Lcom/android/camera/ui/OnSelectorItemClickListener;)V

    .line 662
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySelectorAdapter:Lcom/android/camera/ui/BeautySelectorAdapter;

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_0

    .line 663
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    :goto_0
    return-void
.end method

.method public initUI()V
    .locals 3

    .line 115
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 116
    iget v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekbarType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_0

    .line 117
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SelectorItem;

    invoke-virtual {v0}, Lcom/android/camera/ui/SelectorItem;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    goto :goto_0

    .line 119
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->listKey:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SelectorItem;

    invoke-virtual {v0}, Lcom/android/camera/ui/SelectorItem;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    .line 121
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorKey:Ljava/lang/String;

    .line 123
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/SeekBarControlUI$1;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSelectorItemClicked(Ljava/lang/String;I)V
    .locals 2

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSelectorItemClicked key = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_SeekBarControlUI"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->key:Ljava/lang/String;

    .line 682
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_beauty_skin_key"

    .line 683
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_camera2_enlarge_eye_key"

    .line 684
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_camera2_slender_face_key"

    .line 685
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 686
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBar:Landroid/widget/SeekBar;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 687
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySelectorAdapter:Lcom/android/camera/ui/BeautySelectorAdapter;

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/BeautySelectorAdapter;->getIndex(I)V

    .line 688
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySelectorAdapter:Lcom/android/camera/ui/BeautySelectorAdapter;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public seTimeLapseBtnVisibility(Z)V
    .locals 0

    .line 786
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mTimeLapseBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setBeautySeekBarUIVisibility(Z)V
    .locals 2

    .line 727
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBarLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 728
    iput-boolean p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    .line 729
    iget-boolean v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 731
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyForQuick()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 732
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mBeautySeekBar:Landroid/widget/SeekBar;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_1

    .line 734
    :cond_2
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    :goto_1
    return-void
.end method

.method public setCloseFrontBokenModuleVisibility(Z)V
    .locals 0

    .line 753
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->close_FrontBoken_module:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setCloseModuleVisibility(Z)V
    .locals 0

    .line 802
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->closeModule:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setExposureTimeVisibility(Z)V
    .locals 0

    .line 798
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setFaceBeautyBtnBackground(Z)V
    .locals 0

    .line 672
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const p1, 0x7f0801a6

    goto :goto_0

    :cond_1
    const p1, 0x7f0801a4

    .line 673
    :goto_0
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method

.method public setFaceBeautyBtnVisibility(Z)V
    .locals 0

    .line 766
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFaceBeautyBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setFilterBtnVisibility(Z)V
    .locals 1

    .line 776
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getIsOpenDialog()Z

    move-result v0

    if-nez v0, :cond_1

    .line 777
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFiletBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setFrontBokenBtnVisibility(Z)V
    .locals 0

    .line 782
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mFrontBokenBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setGoogleLensBtnVisibility(Z)V
    .locals 1

    .line 770
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getIsOpenDialog()Z

    move-result v0

    if-nez v0, :cond_1

    .line 771
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mGoogleLensBtn:Lcom/android/camera/ui/BackgroundRotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setHyxZoomSelecterPostionSpecial()V
    .locals 3

    .line 897
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070189

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 898
    iget-boolean v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-eqz v1, :cond_0

    .line 899
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070196

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 901
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 902
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->hyxZoomSelecterParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setLightEffectBtnVisibility(Z)V
    .locals 0

    .line 794
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLightEffectBtn:Lcom/android/camera/ui/RotateImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setLongExpBtnVisibility(Z)V
    .locals 0

    .line 790
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mLongExpBtn:Lcom/android/camera/ui/RotateButton;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public setLongexpRulerViewPosition()V
    .locals 2

    .line 849
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0701a5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 850
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 851
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setParentViewVisibility(Z)V
    .locals 0

    .line 806
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->view:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setQuickZoomPostion()V
    .locals 3

    .line 859
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070158

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 860
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070156

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 862
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 863
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 866
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setQuickZoomPostionSpecial()V
    .locals 4

    .line 871
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 872
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07018b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 883
    iget-boolean v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    const v3, 0x7f070196

    if-eqz v2, :cond_0

    .line 884
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 886
    :cond_0
    iget-boolean v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    if-eqz v2, :cond_1

    .line 887
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 888
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 890
    :cond_1
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 891
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->quickZoomParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 893
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 894
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setRulerViewPosition()V
    .locals 2

    .line 854
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070156

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 855
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 856
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setSeekBarControlVisibility(Z)V
    .locals 2

    .line 693
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    .line 694
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    .line 696
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/SeekBarControlUI;->setSelectorUIVisibility(Z)V

    return-void
.end method

.method public setSeekBarUIVisibility(Z)V
    .locals 2

    .line 704
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/ui/SeekBarControlUI$15;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/ui/SeekBarControlUI$15;-><init>(Lcom/android/camera/ui/SeekBarControlUI;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setSelectorUIVisibility(Z)V
    .locals 2

    .line 760
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 761
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecyclerContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 762
    :cond_1
    iput-boolean p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    return-void
.end method

.method public showWithAnim(I)V
    .locals 12

    .line 329
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070412

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 330
    iget-object v1, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070196

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    .line 331
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getHeight()I

    .line 332
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0704e0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne p1, v6, :cond_0

    .line 336
    invoke-virtual {p0, v6}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarControlVisibility(Z)V

    goto :goto_0

    :cond_0
    if-ne p1, v5, :cond_1

    .line 339
    invoke-virtual {p0, v6}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    .line 341
    iget-object v0, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move v0, v2

    goto :goto_1

    :cond_1
    if-ne p1, v3, :cond_2

    .line 345
    invoke-virtual {p0, v4}, Lcom/android/camera/ui/SeekBarControlUI;->setBeautySeekBarUIVisibility(Z)V

    .line 346
    invoke-virtual {p0, v6}, Lcom/android/camera/ui/SeekBarControlUI;->setSelectorUIVisibility(Z)V

    :goto_0
    move v0, v1

    goto :goto_1

    .line 349
    :cond_2
    invoke-virtual {p0, v6}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarUIVisibility(Z)V

    :goto_1
    new-array v1, v5, [F

    aput v0, v1, v4

    const/4 v2, 0x0

    aput v2, v1, v6

    const-string v7, "translationY"

    .line 353
    invoke-static {v7, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 354
    iget-object v8, p0, Lcom/android/camera/ui/SeekBarControlUI;->mSeekBarControlUI:Landroid/widget/LinearLayout;

    filled-new-array {v1}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    new-array v8, v5, [F

    aput v0, v8, v4

    aput v2, v8, v6

    .line 356
    invoke-static {v7, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    .line 357
    iget-object v9, p0, Lcom/android/camera/ui/SeekBarControlUI;->buttonFrameLayout:Landroid/widget/FrameLayout;

    filled-new-array {v8}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v8

    new-array v9, v5, [F

    aput v0, v9, v4

    aput v2, v9, v6

    .line 359
    invoke-static {v7, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    .line 360
    iget-object v10, p0, Lcom/android/camera/ui/SeekBarControlUI;->exposureTime:Landroid/widget/TextView;

    filled-new-array {v9}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v9

    new-array v10, v5, [F

    aput v2, v10, v4

    neg-float v0, v0

    aput v0, v10, v6

    .line 362
    invoke-static {v7, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    .line 363
    iget-object v11, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v11}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v11

    iget-object v11, v11, Lcom/android/camera/CaptureUI;->mQuickZoomText:Lcom/android/camera/ui/QuickZoomText;

    filled-new-array {v10}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v10

    new-array v11, v5, [F

    aput v2, v11, v4

    aput v0, v11, v6

    .line 364
    invoke-static {v7, v11}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 365
    iget-object v2, p0, Lcom/android/camera/ui/SeekBarControlUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v2

    iget-object v2, v2, Lcom/android/camera/CaptureUI;->mHyxZoomSelecter:Landroid/widget/HorizontalScrollView;

    filled-new-array {v0}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 366
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    if-eq p1, v6, :cond_5

    if-ne p1, v3, :cond_3

    goto :goto_2

    :cond_3
    if-ne p1, v5, :cond_4

    .line 371
    filled-new-array {v1, v8, v10, v9}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 372
    filled-new-array {v1, v8, v0, v9}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_3

    .line 374
    :cond_4
    filled-new-array {v1, v8}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_3

    .line 368
    :cond_5
    :goto_2
    filled-new-array {v1, v8, v10}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 369
    filled-new-array {v1, v8, v0}, [Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :goto_3
    const-wide/16 v0, 0x12c

    .line 376
    invoke-virtual {v2, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 377
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 378
    new-instance p1, Lcom/android/camera/ui/SeekBarControlUI$11;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/SeekBarControlUI$11;-><init>(Lcom/android/camera/ui/SeekBarControlUI;)V

    invoke-virtual {v2, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 397
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
