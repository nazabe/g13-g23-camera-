.class public Lcom/android/camera/ui/FlashToggleButton;
.super Lcom/android/camera/ui/RotateImageView;
.source "FlashToggleButton.java"


# instance fields
.field private cameraFlashIcon:[I

.field private mContext:Landroid/content/Context;

.field private mIndex:I

.field private mIsVideoFlash:Z

.field private mSettingsManager:Lcom/android/camera/SettingsManager;

.field private videoFlashIcon:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 51
    invoke-direct {p0, p1}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f08016a

    const v1, 0x7f080169

    const v2, 0x7f080168

    .line 44
    filled-new-array {v0, v1, v2}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/ui/FlashToggleButton;->cameraFlashIcon:[I

    .line 45
    filled-new-array {v0, v2}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->videoFlashIcon:[I

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/RotateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p2, 0x7f08016a

    const v0, 0x7f080169

    const v1, 0x7f080168

    .line 44
    filled-new-array {p2, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->cameraFlashIcon:[I

    .line 45
    filled-new-array {p2, v1}, [I

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/FlashToggleButton;->videoFlashIcon:[I

    .line 57
    iput-object p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/FlashToggleButton;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/android/camera/ui/FlashToggleButton;->mIsVideoFlash:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/FlashToggleButton;)[I
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/ui/FlashToggleButton;->videoFlashIcon:[I

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/FlashToggleButton;)[I
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/ui/FlashToggleButton;->cameraFlashIcon:[I

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/FlashToggleButton;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/android/camera/ui/FlashToggleButton;->mIndex:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/FlashToggleButton;I)I
    .locals 0

    .line 42
    iput p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mIndex:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/FlashToggleButton;)Lcom/android/camera/SettingsManager;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/ui/FlashToggleButton;->mSettingsManager:Lcom/android/camera/SettingsManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/FlashToggleButton;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/android/camera/ui/FlashToggleButton;->update()V

    return-void
.end method

.method private update()V
    .locals 2

    .line 104
    iget-boolean v0, p0, Lcom/android/camera/ui/FlashToggleButton;->mIsVideoFlash:Z

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->videoFlashIcon:[I

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->cameraFlashIcon:[I

    .line 109
    :goto_0
    iget v1, p0, Lcom/android/camera/ui/FlashToggleButton;->mIndex:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public init(Z)V
    .locals 4

    .line 61
    iput-boolean p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mIsVideoFlash:Z

    if-eqz p1, :cond_0

    const-string p1, "pref_camera2_video_flashmode_key"

    goto :goto_0

    :cond_0
    const-string p1, "pref_camera2_flashmode_key"

    .line 68
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->mSettingsManager:Lcom/android/camera/SettingsManager;

    .line 69
    invoke-virtual {v0, p1}, Lcom/android/camera/SettingsManager;->getValueIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mIndex:I

    .line 70
    iget-object p1, p0, Lcom/android/camera/ui/FlashToggleButton;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v0, "pref_camera2_redeyereduction_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 71
    iget-object v0, p0, Lcom/android/camera/ui/FlashToggleButton;->mContext:Landroid/content/Context;

    const v1, 0x7f12054e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/android/camera/ui/FlashToggleButton;->mSettingsManager:Lcom/android/camera/SettingsManager;

    const-string v2, "pref_camera2_manual_exp_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 74
    iget v2, p0, Lcom/android/camera/ui/FlashToggleButton;->mIndex:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    if-eqz p1, :cond_1

    const-string v2, "on"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 75
    :cond_1
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 79
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    invoke-direct {p0}, Lcom/android/camera/ui/FlashToggleButton;->update()V

    .line 83
    new-instance p1, Lcom/android/camera/ui/FlashToggleButton$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/FlashToggleButton$1;-><init>(Lcom/android/camera/ui/FlashToggleButton;)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_3
    :goto_1
    const/16 p1, 0x8

    .line 76
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
