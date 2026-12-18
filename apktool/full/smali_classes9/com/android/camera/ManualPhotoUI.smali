.class public Lcom/android/camera/ManualPhotoUI;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"


# static fields
.field public static final MAX_SCE_FACTOR:I = 0x4

.field public static final MIN_SCE_FACTOR:I = 0x0

.field public static final SCE_FACTOR_STEP:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_ManualPhotoUI"


# instance fields
.field private click_flag:Z

.field private firstLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private fullLayout:Landroid/widget/LinearLayout;

.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mAutoTextColor:I

.field protected mCameraId:I

.field private mController:Lcom/android/camera/ManualPhotoModuleProxy;

.field private mEvButton:Landroid/widget/ImageButton;

.field private mEvCloseButton:Landroid/widget/TextView;

.field private mEvLayout:Landroid/widget/LinearLayout;

.field private mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

.field private mEvProgressLayout:Landroid/widget/RelativeLayout;

.field private mEvProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mEvProgressValue:I

.field private mEvProgressValueS:Ljava/lang/String;

.field private mEvText:Landroid/widget/TextView;

.field private mEvTextLeft:Landroid/widget/TextView;

.field private mExposTimeLayout:Landroid/widget/LinearLayout;

.field private mExptimeButton:Landroid/widget/ImageButton;

.field private mExptimeCloseButton:Landroid/widget/TextView;

.field private mExptimeLayout:Landroid/widget/LinearLayout;

.field private mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

.field private mExptimeProgressLayout:Landroid/widget/RelativeLayout;

.field private mExptimeProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mExptimeProgressValue:I

.field private mExptimeProgressValueS:Ljava/lang/String;

.field private mExptimeText:Landroid/widget/TextView;

.field private mExptimeTextLeft:Landroid/widget/TextView;

.field private mFocusButton:Landroid/widget/ImageButton;

.field private mFocusCloseButton:Landroid/widget/TextView;

.field private mFocusLayout:Landroid/widget/LinearLayout;

.field private mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

.field private mFocusProgressLayout:Landroid/widget/RelativeLayout;

.field private mFocusProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mFocusProgressValue:I

.field private mFocusProgressValueS:Ljava/lang/String;

.field private mFocusText:Landroid/widget/TextView;

.field private mFocusTextLeft:Landroid/widget/TextView;

.field private mIsoButton:Landroid/widget/ImageButton;

.field private mIsoCloseButton:Landroid/widget/TextView;

.field private mIsoLayout:Landroid/widget/LinearLayout;

.field private mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

.field private mIsoProgressLayout:Landroid/widget/RelativeLayout;

.field private mIsoProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mIsoProgressValue:I

.field private mIsoProgressValueS:Ljava/lang/String;

.field private mIsoText:Landroid/widget/TextView;

.field private mIsoTextLeft:Landroid/widget/TextView;

.field private mNunAutoTextColor:I

.field private mParent:Landroid/widget/FrameLayout;

.field private mResetButton:Landroid/widget/ImageButton;

.field private mResetLayout:Landroid/widget/RelativeLayout;

.field private mSoundPool:Landroid/media/SoundPool;

.field private mWbButton:Landroid/widget/ImageButton;

.field private mWbCloseButton:Landroid/widget/TextView;

.field private mWbLayout:Landroid/widget/LinearLayout;

.field private mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

.field private mWbProgressLayout:Landroid/widget/RelativeLayout;

.field private mWbProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mWbProgressValue:I

.field private mWbProgressValueS:Ljava/lang/String;

.field private mWbText:Landroid/widget/TextView;

.field private mWbTextLeft:Landroid/widget/TextView;

.field private mWheel:I

.field private manualEvLayout:Landroid/widget/LinearLayout;

.field private manualExptimeLayout:Landroid/widget/LinearLayout;

.field private manualIsoLayout:Landroid/widget/LinearLayout;

.field private manualWbLayout:Landroid/widget/LinearLayout;

.field private manual_ev_value_1:Landroid/widget/TextView;

.field private manual_ev_value_2:Landroid/widget/TextView;

.field private manual_ev_value_3:Landroid/widget/TextView;

.field private manual_ev_value_4:Landroid/widget/TextView;

.field private manual_ev_value_5:Landroid/widget/TextView;

.field private manual_exptime_value_1:Landroid/widget/TextView;

.field private manual_exptime_value_2:Landroid/widget/TextView;

.field private manual_exptime_value_3:Landroid/widget/TextView;

.field private manual_exptime_value_4:Landroid/widget/TextView;

.field private manual_exptime_value_5:Landroid/widget/TextView;

.field private manual_focus_value_1:Landroid/widget/TextView;

.field private manual_focus_value_2:Landroid/widget/TextView;

.field private manual_focus_value_3:Landroid/widget/TextView;

.field private manual_focus_value_4:Landroid/widget/TextView;

.field private manual_focus_value_5:Landroid/widget/TextView;

.field private manual_iso_value_1:Landroid/widget/TextView;

.field private manual_iso_value_2:Landroid/widget/TextView;

.field private manual_iso_value_3:Landroid/widget/TextView;

.field private manual_iso_value_4:Landroid/widget/TextView;

.field private manual_iso_value_5:Landroid/widget/TextView;

.field private manual_wb_value_1:Landroid/widget/TextView;

.field private manual_wb_value_2:Landroid/widget/TextView;

.field private manual_wb_value_3:Landroid/widget/TextView;

.field private manual_wb_value_4:Landroid/widget/TextView;

.field private manual_wb_value_5:Landroid/widget/TextView;

.field private manualfocusLayout:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/ManualPhotoModuleProxy;)V
    .locals 1

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mCameraId:I

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->firstLines:Ljava/util/List;

    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Lcom/android/camera/ManualPhotoUI;->click_flag:Z

    .line 157
    new-instance v0, Lcom/android/camera/ManualPhotoUI$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ManualPhotoUI$1;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 174
    new-instance v0, Lcom/android/camera/ManualPhotoUI$2;

    invoke-direct {v0, p0}, Lcom/android/camera/ManualPhotoUI$2;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 192
    new-instance v0, Lcom/android/camera/ManualPhotoUI$3;

    invoke-direct {v0, p0}, Lcom/android/camera/ManualPhotoUI$3;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 210
    new-instance v0, Lcom/android/camera/ManualPhotoUI$4;

    invoke-direct {v0, p0}, Lcom/android/camera/ManualPhotoUI$4;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 227
    new-instance v0, Lcom/android/camera/ManualPhotoUI$5;

    invoke-direct {v0, p0}, Lcom/android/camera/ManualPhotoUI$5;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 248
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 249
    iput-object p2, p0, Lcom/android/camera/ManualPhotoUI;->mController:Lcom/android/camera/ManualPhotoModuleProxy;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ManualPhotoModuleProxy;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mController:Lcom/android/camera/ManualPhotoModuleProxy;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoUI;->setAllGrayExceptCurrent(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/android/camera/ManualPhotoUI;Ljava/lang/String;Landroid/widget/ImageButton;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ManualPhotoUI;->changeProItemIconBgAndRs(Ljava/lang/String;Landroid/widget/ImageButton;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/android/camera/ManualPhotoUI;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/android/camera/ManualPhotoUI;->click_flag:Z

    return p0
.end method

.method static synthetic access$1800(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/ImageButton;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/ManualPhotoUI;Lcom/android/camera/ui/ExtendsSeekBar;)Z
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/android/camera/ManualPhotoUI;->canPlayWheelSound(Lcom/android/camera/ui/ExtendsSeekBar;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/LinearLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/ManualPhotoUI;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/android/camera/ManualPhotoUI;->mWheel:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/camera/ManualPhotoUI;)Landroid/media/SoundPool;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mSoundPool:Landroid/media/SoundPool;

    return-object p0
.end method

.method static synthetic access$500(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    return-object p0
.end method

.method static synthetic access$600(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    return-object p0
.end method

.method static synthetic access$700(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ManualPhotoUI;)Lcom/android/camera/ui/ExtendsSeekBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/FrameLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private canPlayWheelSound(Lcom/android/camera/ui/ExtendsSeekBar;)Z
    .locals 0

    .line 1751
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mSoundPool:Landroid/media/SoundPool;

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private changeProItemIconBgAndRs(Ljava/lang/String;Landroid/widget/ImageButton;)V
    .locals 4

    if-eqz p2, :cond_15

    .line 1796
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "AF"

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "ISO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "WB"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "EV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "A"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v3, v2

    :goto_0
    const/16 p1, 0x41

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_1

    .line 1857
    :pswitch_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    const v1, 0x7f080267

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    .line 1858
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_6

    .line 1859
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1860
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1861
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1862
    :cond_5
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1863
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f080266

    .line 1864
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1867
    :cond_6
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1868
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1869
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1870
    :cond_7
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1871
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f080268

    .line 1872
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1817
    :pswitch_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    const v1, 0x7f080439

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    .line 1818
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_9

    .line 1819
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 1820
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1821
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1822
    :cond_8
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1823
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f080438

    .line 1824
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1827
    :cond_9
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1828
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1829
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1830
    :cond_a
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1831
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f08043d

    .line 1832
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1877
    :pswitch_2
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    const v0, 0x7f0801da

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string v1, "0.0"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    .line 1878
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string v1, "0"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 1879
    :cond_b
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1880
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1881
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1882
    :cond_c
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1883
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f0801d8

    .line 1884
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1887
    :cond_d
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1888
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1889
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1890
    :cond_e
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1891
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f0801e3

    .line 1892
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1798
    :pswitch_3
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mFocusText:Landroid/widget/TextView;

    const v0, 0x7f08021a

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1799
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1800
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1801
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1802
    :cond_f
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1803
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f080219

    .line 1804
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    .line 1807
    :cond_10
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 1808
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1809
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1810
    :cond_11
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1811
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f08021d

    .line 1812
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1837
    :pswitch_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    const v1, 0x7f0803bc

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    .line 1838
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_13

    .line 1839
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 1840
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1841
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1842
    :cond_12
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1843
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f0803bb

    .line 1844
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1847
    :cond_13
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isGrayCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 1848
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1849
    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1850
    :cond_14
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1851
    invoke-direct {p0, p2}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoGaryBg(Landroid/widget/ImageButton;)V

    const p0, 0x7f0803bd

    .line 1852
    invoke-virtual {p2, p0}, Landroid/widget/ImageButton;->setImageResource(I)V

    :cond_15
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_4
        0x825 -> :sswitch_3
        0x8b1 -> :sswitch_2
        0xacb -> :sswitch_1
        0x11c65 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getBlockerHeight()I
    .locals 1

    .line 330
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f07007f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method private isGrayCircle(Landroid/widget/ImageButton;)Z
    .locals 1

    .line 1770
    invoke-virtual {p1}, Landroid/widget/ImageButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1771
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080177

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isPurpleCircle(Landroid/widget/ImageButton;)Z
    .locals 1

    .line 1780
    invoke-virtual {p1}, Landroid/widget/ImageButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1781
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0804f4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isWhiteCircle(Landroid/widget/ImageButton;)Z
    .locals 1

    .line 1775
    invoke-virtual {p1}, Landroid/widget/ImageButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1776
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f08059a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private setAllGrayExceptCurrent(Ljava/lang/String;)V
    .locals 5

    .line 1661
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    const v1, 0x7f080177

    if-eqz v0, :cond_0

    const-string v0, "AF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1662
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1663
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoUI;->setFocusButtonRs()V

    .line 1666
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const/16 v2, 0x41

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    const-string v0, "WB"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1667
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1668
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    .line 1669
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_1

    .line 1670
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v4, 0x7f080438

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_0

    .line 1672
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v4, 0x7f08043d

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1675
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_4

    const-string v0, "A"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1676
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1677
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    .line 1678
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_3

    .line 1679
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    const v4, 0x7f0803bb

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1681
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    const v4, 0x7f0803bd

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1684
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_6

    const-string v0, "ISO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1685
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1686
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    .line 1687
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_5

    .line 1688
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    const v2, 0x7f080266

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_2

    .line 1690
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    const v2, 0x7f080268

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1693
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_7

    const-string v0, "EV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 1694
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1695
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoUI;->setEvButtonRs()V

    :cond_7
    return-void
.end method

.method private setAllInit()V
    .locals 3

    .line 1701
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 1702
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoUI;->setFocusButtonRs()V

    .line 1704
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v1, 0x7f1208ab

    if-eqz v0, :cond_2

    .line 1705
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1706
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v2, 0x7f080438

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_0

    .line 1708
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v2, 0x7f08043d

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1711
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_4

    .line 1712
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1713
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    const v1, 0x7f0803bb

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1715
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    const v1, 0x7f0803bd

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1718
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_6

    .line 1719
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f1208b3

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1720
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    const v1, 0x7f080266

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_2

    .line 1722
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    const v1, 0x7f080268

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1725
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_7

    .line 1726
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoUI;->setEvButtonRs()V

    :cond_7
    return-void
.end method

.method private setEvButtonRs()V
    .locals 2

    .line 1652
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "0.0"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    .line 1653
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1654
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    const v0, 0x7f0801d8

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_0

    .line 1656
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    const v0, 0x7f0801e3

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method private setFocusButtonRs()V
    .locals 2

    .line 1644
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "AF"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1645
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    const v0, 0x7f080219

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_0

    .line 1647
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    const v0, 0x7f08021d

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method private setProItemAutoGaryBg(Landroid/widget/ImageButton;)V
    .locals 1

    .line 1762
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f080177

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V
    .locals 1

    .line 1758
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f08059a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V
    .locals 2

    if-eqz p3, :cond_e

    .line 1902
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "ISO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "WB"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "EV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "AF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "A"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const p1, 0x7f080267

    if-eqz p2, :cond_5

    .line 1937
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1938
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1939
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    :cond_5
    if-nez p2, :cond_6

    .line 1940
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 1941
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1942
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    :cond_6
    return-void

    :pswitch_1
    const p1, 0x7f080439

    if-eqz p2, :cond_7

    .line 1915
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1916
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1917
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    :cond_7
    if-nez p2, :cond_8

    .line 1918
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p2

    if-nez p2, :cond_8

    .line 1919
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1920
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_1

    :cond_8
    return-void

    .line 1948
    :pswitch_2
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    const p2, 0x7f0801da

    const-string v0, "0.0"

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 1949
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1950
    invoke-virtual {p3, p2}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    .line 1951
    :cond_9
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 1952
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1953
    invoke-virtual {p3, p2}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    :cond_a
    return-void

    :pswitch_3
    const p1, 0x7f08021a

    if-eqz p2, :cond_b

    .line 1904
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1905
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1906
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    :cond_b
    if-nez p2, :cond_c

    .line 1907
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p2

    if-nez p2, :cond_c

    .line 1908
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1909
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    :cond_c
    return-void

    :pswitch_4
    const p1, 0x7f0803bc

    if-eqz p2, :cond_d

    .line 1926
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isWhiteCircle(Landroid/widget/ImageButton;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1927
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemAutoWhiteBg(Landroid/widget/ImageButton;)V

    .line 1928
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1

    :cond_d
    if-nez p2, :cond_e

    .line 1929
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->isPurpleCircle(Landroid/widget/ImageButton;)Z

    move-result p2

    if-nez p2, :cond_e

    .line 1930
    invoke-direct {p0, p3}, Lcom/android/camera/ManualPhotoUI;->setProItemPurpleBg(Landroid/widget/ImageButton;)V

    .line 1931
    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    nop

    :cond_e
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_4
        0x825 -> :sswitch_3
        0x8b1 -> :sswitch_2
        0xacb -> :sswitch_1
        0x11c65 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setProItemPurpleBg(Landroid/widget/ImageButton;)V
    .locals 1

    .line 1766
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0804f4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1786
    iget p1, p0, Lcom/android/camera/ManualPhotoUI;->mAutoTextColor:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1787
    iget p0, p0, Lcom/android/camera/ManualPhotoUI;->mAutoTextColor:I

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 1789
    :cond_0
    iget p1, p0, Lcom/android/camera/ManualPhotoUI;->mNunAutoTextColor:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1790
    iget p0, p0, Lcom/android/camera/ManualPhotoUI;->mNunAutoTextColor:I

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public EvRotateAni0To90()V
    .locals 6

    .line 1465
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualEvLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1466
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1467
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1469
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1470
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1471
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1473
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1474
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1475
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1477
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1478
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1479
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1481
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1482
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1483
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1485
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1486
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1487
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1489
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1490
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1491
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1493
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1494
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1495
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public EvRotateAni180To270()V
    .locals 6

    .line 1499
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualEvLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1500
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1501
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1503
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1504
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1505
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1507
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1508
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1509
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1511
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1512
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1513
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1515
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1516
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1517
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1519
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1520
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1521
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1523
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1524
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1525
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1527
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1528
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1529
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_1
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_2
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_4
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_5
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_6
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_7
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public EvRotateAni270To180()V
    .locals 6

    .line 1532
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualEvLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1533
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1534
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1536
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1537
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1538
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1540
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1541
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1542
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1544
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1545
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1546
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1548
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1549
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1550
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1552
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1553
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1554
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1556
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1557
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1558
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1560
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1561
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1562
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_1
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_4
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_5
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_6
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_7
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public EvRotateAni90To0()V
    .locals 6

    .line 1565
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualEvLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1566
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1567
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1569
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1570
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1571
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1573
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1574
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1575
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1577
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1578
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1579
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1581
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1582
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1583
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1585
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1586
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1587
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1589
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1590
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1591
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1593
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1594
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1595
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public ExptimeRotateAni0To90()V
    .locals 6

    .line 1199
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualExptimeLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1200
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1201
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1203
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1204
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1205
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1207
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1208
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1209
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1211
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1212
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1213
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1215
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1216
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1217
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1219
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1220
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1221
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1223
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1224
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1225
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1227
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1228
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1229
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public ExptimeRotateAni180To270()V
    .locals 6

    .line 1232
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualExptimeLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1233
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1234
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1236
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1237
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1238
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1240
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1241
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1242
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1244
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1245
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1246
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1248
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1249
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1250
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1252
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1253
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1254
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1256
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1257
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1258
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1260
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1261
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1262
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_1
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_2
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_4
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_5
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_6
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_7
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public ExptimeRotateAni270To180()V
    .locals 6

    .line 1265
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualExptimeLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1266
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1267
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1269
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1270
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1271
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1273
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1274
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1275
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1277
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1278
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1279
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1281
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1282
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1283
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1285
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1286
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1287
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1289
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1290
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1291
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1293
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1294
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1295
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_1
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_4
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_5
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_6
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_7
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public ExptimeRotateAni90To0()V
    .locals 6

    .line 1298
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualExptimeLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1299
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1300
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1302
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1303
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1304
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1306
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1307
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1308
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1310
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1311
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1312
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1314
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1315
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1316
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1318
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1319
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1320
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1322
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1323
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1324
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1326
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1327
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1328
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public IsoRotateAni0To90()V
    .locals 6

    .line 1332
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualIsoLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1333
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1334
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1336
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1337
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1338
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1340
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1341
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1342
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1344
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1345
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1346
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1348
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1349
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1350
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1352
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1353
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1354
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1356
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1357
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1358
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1360
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1361
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1362
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public IsoRotateAni180To270()V
    .locals 6

    .line 1365
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualIsoLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1366
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1367
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1369
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1370
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1371
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1373
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1374
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1375
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1377
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1378
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1379
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1381
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1382
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1383
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1385
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1386
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1387
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1389
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1390
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1391
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1393
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1394
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1395
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_1
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_2
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_4
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_5
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_6
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_7
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public IsoRotateAni270To180()V
    .locals 6

    .line 1398
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualIsoLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1399
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1400
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1402
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1403
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1404
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1406
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1407
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1408
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1410
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1411
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1412
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1414
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1415
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1416
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1418
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1419
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1420
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1422
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1423
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1424
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1426
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1427
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1428
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_1
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_4
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_5
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_6
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_7
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public IsoRotateAni90To0()V
    .locals 6

    .line 1431
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualIsoLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1432
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1433
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1435
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1436
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1437
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1439
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1440
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1441
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1443
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1444
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1445
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1447
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1448
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1449
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1451
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1452
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1453
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1455
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1456
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1457
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1459
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1460
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1461
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public WbRotateAni0To90()V
    .locals 6

    .line 1066
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualWbLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1067
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1068
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1070
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1071
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1072
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1074
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1075
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1076
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1078
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1079
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1080
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1082
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1083
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1084
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1086
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1087
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1088
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1090
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1091
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1092
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1094
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1095
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1096
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public WbRotateAni180To270()V
    .locals 6

    .line 1099
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualWbLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1100
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1101
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1103
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1104
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1105
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1107
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1108
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1109
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1111
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1112
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1113
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1115
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1116
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1117
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1119
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1120
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1121
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1123
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1124
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1125
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1127
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1128
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1129
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_1
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_2
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_4
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_5
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_6
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_7
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public WbRotateAni270To180()V
    .locals 6

    .line 1132
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualWbLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1133
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1134
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1136
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1137
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1138
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1140
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1141
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1142
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1144
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1145
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1146
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1148
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1149
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1150
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1152
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1153
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1154
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1156
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1157
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1158
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1160
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1161
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1162
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_1
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_4
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_5
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_6
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_7
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public WbRotateAni90To0()V
    .locals 6

    .line 1165
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualWbLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1166
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1167
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1169
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1170
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1171
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1173
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1174
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1175
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1177
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1178
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1179
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1181
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1182
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1183
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1185
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1186
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1187
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1189
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1190
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1191
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1193
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1194
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1195
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public adjustAFLayout()V
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v0

    if-nez v0, :cond_1

    .line 508
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 510
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public focusRotateAni0To90()V
    .locals 6

    .line 933
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 934
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 935
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 937
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 938
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 939
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 941
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 942
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 943
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 945
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 946
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 947
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 949
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 950
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 951
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 953
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 954
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 955
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 957
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 958
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 959
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 961
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 962
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 963
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x42b40000    # 90.0f
    .end array-data
.end method

.method public focusRotateAni180To270()V
    .locals 6

    .line 966
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 967
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 968
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 970
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 971
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 972
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 974
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 975
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 976
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 978
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 979
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 980
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 982
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 983
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 984
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 986
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 987
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 988
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 990
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 991
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 992
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 994
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 995
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 996
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_1
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_2
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_4
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_5
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_6
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data

    :array_7
    .array-data 4
        0x43340000    # 180.0f
        0x43870000    # 270.0f
    .end array-data
.end method

.method public focusRotateAni270To180()V
    .locals 6

    .line 999
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1000
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1001
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1003
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1004
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1005
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1007
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1008
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1009
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1011
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1012
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1013
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1015
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1016
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1017
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1019
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1020
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1021
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1023
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1024
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1025
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1027
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1028
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1029
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_1
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_4
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_5
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_6
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data

    :array_7
    .array-data 4
        0x43870000    # 270.0f
        0x43340000    # 180.0f
    .end array-data
.end method

.method public focusRotateAni90To0()V
    .locals 6

    .line 1032
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "rotation"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0xc8

    .line 1033
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1034
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1036
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1037
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1038
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1040
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_1:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1041
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1042
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1044
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_2:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1045
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1046
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1048
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_3:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1049
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1050
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1052
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_4:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1053
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1054
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1056
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_5:Landroid/widget/TextView;

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1057
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1058
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1060
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    new-array v0, v1, [F

    fill-array-data v0, :array_7

    invoke-static {p0, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 1061
    invoke-virtual {p0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1062
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public getCameraID()I
    .locals 2

    .line 295
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_id_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mCameraId:I

    return v0
.end method

.method public hideAllSeeekbar()V
    .locals 2

    .line 1731
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1732
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1733
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1734
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1735
    :cond_3
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p0, :cond_4

    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method public init()V
    .locals 4

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "init"

    .line 257
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->initPrivateUI()V

    .line 259
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomAndRuler()V

    .line 260
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 261
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->setZoomPostionBeforeClick()V

    .line 262
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mSoundPool:Landroid/media/SoundPool;

    if-nez v0, :cond_0

    .line 264
    new-instance v0, Landroid/media/SoundPool;

    const/4 v2, 0x5

    const/4 v3, 0x1

    invoke-direct {v0, v3, v2, v1}, Landroid/media/SoundPool;-><init>(III)V

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mSoundPool:Landroid/media/SoundPool;

    .line 265
    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    const v2, 0x7f110006

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mWheel:I

    :cond_0
    return-void
.end method

.method public initNewUI()V
    .locals 3

    .line 515
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 516
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->setSmallTabModeId(I)V

    .line 517
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 518
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 519
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->onLayout()V

    .line 520
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method

.method protected initPrivateUI()V
    .locals 7

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "initPrivateUI"

    .line 348
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602e3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mAutoTextColor:I

    .line 350
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602bf

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mNunAutoTextColor:I

    .line 351
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    .line 352
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v1, "layout_inflater"

    .line 353
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 354
    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v2, 0x7f0c007d

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 356
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->firstLines:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLines()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->firstLines:Ljava/util/List;

    const/16 v1, 0x8

    .line 358
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 359
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v3}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 361
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->getFirstLocated()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 362
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->initNewUI()V

    goto :goto_0

    .line 364
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/android/camera/ManualPhotoUI$7;

    invoke-direct {v2, p0}, Lcom/android/camera/ManualPhotoUI$7;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 373
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v2, 0x7f09032a

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExposTimeLayout:Landroid/widget/LinearLayout;

    .line 374
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 376
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901de

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeLayout:Landroid/widget/LinearLayout;

    .line 377
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v2, 0x7f090206

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbLayout:Landroid/widget/LinearLayout;

    .line 378
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v3, 0x7f0901eb

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusLayout:Landroid/widget/LinearLayout;

    .line 379
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v4, 0x7f0901d1

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvLayout:Landroid/widget/LinearLayout;

    .line 380
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v5, 0x7f0901f8

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoLayout:Landroid/widget/LinearLayout;

    .line 382
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090204

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    .line 383
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901dc

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    .line 384
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e9

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    .line 385
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f6

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    .line 386
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901cf

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    .line 388
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901ef

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusText:Landroid/widget/TextView;

    .line 389
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d5

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    .line 390
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901fc

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    .line 391
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020a

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    .line 392
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e2

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    .line 394
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f0

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    .line 395
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d6

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    .line 396
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901fd

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    .line 397
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020b

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    .line 398
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e3

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    .line 400
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d7

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_1:Landroid/widget/TextView;

    .line 401
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d8

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_2:Landroid/widget/TextView;

    .line 402
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d9

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_3:Landroid/widget/TextView;

    .line 403
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901da

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_4:Landroid/widget/TextView;

    .line 404
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901db

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_ev_value_5:Landroid/widget/TextView;

    .line 406
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901fe

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_1:Landroid/widget/TextView;

    .line 407
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901ff

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_2:Landroid/widget/TextView;

    .line 408
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090200

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_3:Landroid/widget/TextView;

    .line 409
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090201

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_4:Landroid/widget/TextView;

    .line 410
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090202

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_iso_value_5:Landroid/widget/TextView;

    .line 412
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e4

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_1:Landroid/widget/TextView;

    .line 413
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e5

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_2:Landroid/widget/TextView;

    .line 414
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e6

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_3:Landroid/widget/TextView;

    .line 415
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e7

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_4:Landroid/widget/TextView;

    .line 416
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901e8

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_exptime_value_5:Landroid/widget/TextView;

    .line 418
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020c

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_1:Landroid/widget/TextView;

    .line 419
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020d

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_2:Landroid/widget/TextView;

    .line 420
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020e

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_3:Landroid/widget/TextView;

    .line 421
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f09020f

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_4:Landroid/widget/TextView;

    .line 422
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090210

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_wb_value_5:Landroid/widget/TextView;

    .line 424
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f1

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_1:Landroid/widget/TextView;

    .line 425
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f2

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_2:Landroid/widget/TextView;

    .line 426
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f3

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_3:Landroid/widget/TextView;

    .line 427
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f4

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_4:Landroid/widget/TextView;

    .line 428
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f5

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manual_focus_value_5:Landroid/widget/TextView;

    .line 430
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901ea

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    .line 431
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d0

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    .line 432
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f7

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    .line 433
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901dd

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    .line 434
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090205

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    .line 436
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901ec

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    .line 437
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f090207

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    .line 438
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901df

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    .line 439
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901f9

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    .line 440
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0901d2

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    .line 442
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v6, 0x7f0900c6

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    .line 443
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    .line 444
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualWbLayout:Landroid/widget/LinearLayout;

    .line 445
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualExptimeLayout:Landroid/widget/LinearLayout;

    .line 446
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualIsoLayout:Landroid/widget/LinearLayout;

    .line 447
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualEvLayout:Landroid/widget/LinearLayout;

    .line 450
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901ac

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mResetLayout:Landroid/widget/RelativeLayout;

    .line 451
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f090203

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mResetButton:Landroid/widget/ImageButton;

    .line 453
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f090209

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ExtendsSeekBar;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    .line 454
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901e1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ExtendsSeekBar;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    .line 455
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901fb

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ExtendsSeekBar;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    .line 456
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901ee

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ExtendsSeekBar;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    .line 457
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mParent:Landroid/widget/FrameLayout;

    const v1, 0x7f0901d4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/ExtendsSeekBar;

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    .line 459
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 460
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 461
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_wb_progress_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressValueS:Ljava/lang/String;

    const/4 v1, 0x0

    .line 462
    iput v1, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressValue:I

    if-eqz v0, :cond_3

    .line 463
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressValue:I

    .line 464
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v3, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressValue:I

    invoke-interface {v0, v2, v3, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 465
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v2, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressValue:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 467
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 468
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 469
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_exptime_progress_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressValueS:Ljava/lang/String;

    .line 470
    iput v1, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressValue:I

    if-eqz v0, :cond_4

    .line 471
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressValue:I

    .line 472
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v3, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressValue:I

    invoke-interface {v0, v2, v3, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 473
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v2, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressValue:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 476
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 477
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 478
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_iso_progress_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressValueS:Ljava/lang/String;

    .line 479
    iput v1, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressValue:I

    if-eqz v0, :cond_5

    .line 480
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressValue:I

    .line 481
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v3, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressValue:I

    invoke-interface {v0, v2, v3, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 482
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v2, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressValue:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 484
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 485
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 486
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_focus_progress_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressValueS:Ljava/lang/String;

    .line 487
    iput v1, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressValue:I

    if-eqz v0, :cond_6

    .line 488
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressValue:I

    .line 489
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v3, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressValue:I

    invoke-interface {v0, v2, v3, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 490
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v2, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressValue:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 492
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->bringToFront()V

    .line 493
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/16 v0, 0x32

    .line 494
    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressValue:I

    .line 495
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_ev_progress_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressValueS:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 496
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressValue:I

    .line 497
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v3, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressValue:I

    invoke-interface {v0, v2, v3, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 498
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    iget v1, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressValue:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 500
    invoke-direct {p0}, Lcom/android/camera/ManualPhotoUI;->setAllInit()V

    .line 501
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->setOnclickListener()V

    .line 502
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->adjustAFLayout()V

    return-void
.end method

.method public isSeekbarShown()Z
    .locals 3

    .line 1741
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1742
    :goto_0
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    move v0, v1

    .line 1743
    :cond_3
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    move v0, v1

    .line 1744
    :cond_5
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_7

    :cond_6
    move v0, v1

    .line 1745
    :cond_7
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v2

    if-nez v2, :cond_9

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_8

    goto :goto_1

    :cond_8
    move v1, v0

    :cond_9
    :goto_1
    return v1
.end method

.method public onOrientationChanged(I)V
    .locals 2

    .line 884
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->manualfocusLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    .line 885
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manualfocusLayout begin orientaion>>>>>>>>>>>>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_ManualPhotoUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x10e

    if-ne p1, v0, :cond_0

    .line 888
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->focusRotateAni0To90()V

    .line 889
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->WbRotateAni0To90()V

    .line 890
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->ExptimeRotateAni0To90()V

    .line 891
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->IsoRotateAni0To90()V

    .line 892
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->EvRotateAni0To90()V

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :cond_0
    const/16 v0, 0x5a

    if-ne p1, v0, :cond_1

    .line 895
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->focusRotateAni0To90()V

    .line 896
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->focusRotateAni180To270()V

    .line 898
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->WbRotateAni0To90()V

    .line 899
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->WbRotateAni180To270()V

    .line 901
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->ExptimeRotateAni0To90()V

    .line 902
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->ExptimeRotateAni180To270()V

    .line 904
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->IsoRotateAni0To90()V

    .line 905
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->IsoRotateAni180To270()V

    .line 907
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->EvRotateAni0To90()V

    .line 908
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->EvRotateAni180To270()V

    goto :goto_1

    :cond_1
    if-nez p1, :cond_2

    .line 911
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->focusRotateAni90To0()V

    .line 912
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->WbRotateAni90To0()V

    .line 913
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->ExptimeRotateAni90To0()V

    .line 914
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->IsoRotateAni90To0()V

    .line 915
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->EvRotateAni90To0()V

    goto :goto_1

    :cond_2
    const/16 v0, 0xb4

    if-ne p1, v0, :cond_3

    .line 918
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->focusRotateAni270To180()V

    .line 919
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->WbRotateAni270To180()V

    .line 920
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->ExptimeRotateAni270To180()V

    .line 921
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->IsoRotateAni270To180()V

    .line 922
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->EvRotateAni270To180()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    const-string p1, "manualfocusLayout exception >>>>>>>>>>>>"

    .line 926
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 0
    return-void
.end method

.method public removeContentContainer()V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 336
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 337
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 338
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/ManualPhotoUI$6;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$6;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resetFunction()V
    .locals 5

    .line 668
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_app_focus_key"

    const-string v3, "0"

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 669
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 670
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_wb_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 671
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 672
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 673
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 674
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_iso_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 675
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 676
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_app_ev_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 677
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    const/16 v2, 0x32

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 678
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    .line 679
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->setAllGray()V

    return-void
.end method

.method public setAllGray()V
    .locals 3

    .line 1620
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    const v1, 0x7f080177

    if-eqz v0, :cond_0

    .line 1621
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1622
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    const v2, 0x7f080219

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1625
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    .line 1626
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1627
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    const v2, 0x7f080438

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1629
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_2

    .line 1630
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1631
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    const v2, 0x7f0803bb

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1633
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_3

    .line 1634
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1635
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    const v2, 0x7f080266

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1637
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_4

    .line 1638
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1639
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    const v0, 0x7f0801d8

    invoke-virtual {p0, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    :cond_4
    return-void
.end method

.method public setEvButtonEnable(Z)V
    .locals 2

    .line 861
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 864
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setAlpha(F)V

    const/4 v0, 0x1

    .line 865
    iput-boolean v0, p0, Lcom/android/camera/ManualPhotoUI;->click_flag:Z

    :cond_0
    if-nez p1, :cond_1

    .line 868
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressBar:Lcom/android/camera/ui/ExtendsSeekBar;

    const/16 v0, 0x32

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 870
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setAlpha(F)V

    const/4 p1, 0x0

    .line 871
    iput-boolean p1, p0, Lcom/android/camera/ManualPhotoUI;->click_flag:Z

    :cond_1
    return-void
.end method

.method public setEvText(Ljava/lang/String;Z)V
    .locals 2

    .line 806
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 807
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 810
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    const-string v0, "0.0"

    .line 812
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mEvTextLeft:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/ManualPhotoUI;->setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 813
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "EV"

    .line 814
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V

    :cond_4
    return-void
.end method

.method public setExpTimeText(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 833
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 834
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 835
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 837
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 838
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 840
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeText:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeTextLeft:Landroid/widget/TextView;

    invoke-direct {p0, p2, p1, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 841
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "A"

    .line 842
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V

    :cond_3
    return-void
.end method

.method public setFocusText(Ljava/lang/String;Z)V
    .locals 1

    .line 793
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 794
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 797
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 799
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mFocusText:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusTextLeft:Landroid/widget/TextView;

    invoke-direct {p0, p2, p1, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 800
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "AF"

    .line 801
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V

    :cond_2
    return-void
.end method

.method public setFullLayoutVisibility(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 877
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 879
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setIsoText(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 848
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 849
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 851
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 852
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 854
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mIsoText:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoTextLeft:Landroid/widget/TextView;

    invoke-direct {p0, p2, p1, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 855
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "ISO"

    .line 856
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V

    :cond_3
    return-void
.end method

.method public setOnclickListener()V
    .locals 2

    .line 525
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/android/camera/ManualPhotoUI$8;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$8;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 539
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/android/camera/ManualPhotoUI$9;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$9;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 552
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/android/camera/ManualPhotoUI$10;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$10;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 565
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/android/camera/ManualPhotoUI$11;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$11;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 578
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_4

    new-instance v1, Lcom/android/camera/ManualPhotoUI$12;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$12;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 598
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusCloseButton:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    new-instance v1, Lcom/android/camera/ManualPhotoUI$13;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$13;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvCloseButton:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    new-instance v1, Lcom/android/camera/ManualPhotoUI$14;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$14;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 622
    :cond_6
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoCloseButton:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    new-instance v1, Lcom/android/camera/ManualPhotoUI$15;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$15;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 634
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeCloseButton:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    new-instance v1, Lcom/android/camera/ManualPhotoUI$16;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$16;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    :cond_8
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbCloseButton:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    new-instance v1, Lcom/android/camera/ManualPhotoUI$17;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$17;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 658
    :cond_9
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mResetButton:Landroid/widget/ImageButton;

    if-eqz v0, :cond_a

    new-instance v1, Lcom/android/camera/ManualPhotoUI$18;

    invoke-direct {v1, p0}, Lcom/android/camera/ManualPhotoUI$18;-><init>(Lcom/android/camera/ManualPhotoUI;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    return-void
.end method

.method public setResetLayoutVisibility(Z)V
    .locals 7

    .line 1600
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setResetLayoutVisibility = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_ManualPhotoUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1601
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_app_focus_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 1602
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_app_wb_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1603
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_app_exptime_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 1604
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v4, "pref_camera2_app_iso_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 1605
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    const-string v5, "pref_camera2_app_ev_key"

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->getCameraID()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 1606
    iget-object v5, p0, Lcom/android/camera/ManualPhotoUI;->mResetLayout:Landroid/widget/RelativeLayout;

    if-eqz v5, :cond_3

    const/16 v6, 0x8

    if-nez p1, :cond_0

    .line 1608
    invoke-virtual {v5, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1

    :cond_0
    const-string p1, "0"

    .line 1610
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v0, v2, v0

    if-nez v0, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 1613
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mResetLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1

    .line 1611
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mResetLayout:Landroid/widget/RelativeLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method public setWbText(Ljava/lang/String;Z)V
    .locals 3

    if-eqz p2, :cond_0

    .line 819
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 820
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    const-string v1, " K"

    if-eqz v0, :cond_1

    .line 821
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 823
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 824
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 826
    :cond_2
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mWbText:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbTextLeft:Landroid/widget/TextView;

    invoke-direct {p0, p2, p1, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemTextColor(ZLandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 827
    iget-object p1, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "WB"

    .line 828
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbButton:Landroid/widget/ImageButton;

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ManualPhotoUI;->setProItemIconBgAndRs(Ljava/lang/String;ZLandroid/widget/ImageButton;)V

    :cond_3
    return-void
.end method

.method public setZoomPostionAfterClick()V
    .locals 5

    .line 318
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07027d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 319
    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07027b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 320
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07005b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 321
    iget-object v3, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    iget-object v3, v3, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x51

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 323
    iget-object v3, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    iget-object v3, v3, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v0, v2

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 324
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    iget-object v3, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    iget-object v3, v3, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 326
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setZoomPostionBeforeClick()V
    .locals 6

    .line 302
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07027e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 303
    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07027c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 304
    iget-object v2, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070405

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 305
    iget-object v3, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07007b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 306
    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v4

    iget-object v4, v4, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x51

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 308
    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v4

    iget-object v4, v4, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v0, v3

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 309
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mZoomView:Landroid/view/View;

    iget-object v4, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v4

    iget-object v4, v4, Lcom/android/camera/CaptureUI;->mZoomViewlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v1, v3

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 311
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerView:Lcom/android/camera/ui/RulerView;

    iget-object v1, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->rulerViewParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 313
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mRulerBackgroundlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public showEV()V
    .locals 3

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "showExpos"

    .line 771
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_5

    .line 773
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 774
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 775
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 776
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 777
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 778
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 779
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const v2, 0x405c5c5c

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 782
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 783
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    goto :goto_0

    .line 785
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->hideAllSeeekbar()V

    .line 787
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 788
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public showExptime()V
    .locals 4

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "showExptime"

    .line 727
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_5

    .line 729
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 730
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 731
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 732
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 733
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const v3, 0x405c5c5c

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 735
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 736
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 738
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 739
    invoke-virtual {p0, v2}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    goto :goto_0

    .line 741
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->hideAllSeeekbar()V

    .line 743
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 744
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public showFocus()V
    .locals 3

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "showFocus"

    .line 683
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_5

    .line 685
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 686
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 687
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const v2, 0x405c5c5c

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 689
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 690
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 691
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 692
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 693
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 695
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    goto :goto_0

    .line 697
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->hideAllSeeekbar()V

    .line 699
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 700
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public showIso()V
    .locals 4

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "showIso"

    .line 749
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_5

    .line 751
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 752
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 753
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 754
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 755
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 756
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const v3, 0x405c5c5c

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 758
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 760
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 761
    invoke-virtual {p0, v2}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    goto :goto_0

    .line 763
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->hideAllSeeekbar()V

    .line 765
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 766
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public showWB()V
    .locals 4

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "showWB"

    .line 705
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_5

    .line 707
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mFocusProgressLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 708
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mWbProgressLayout:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 709
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 710
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->fullLayout:Landroid/widget/LinearLayout;

    const v3, 0x405c5c5c

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 712
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mExptimeProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 713
    :cond_2
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mIsoProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 714
    :cond_3
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mEvProgressLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 716
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 717
    invoke-virtual {p0, v2}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    goto :goto_0

    .line 719
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->hideAllSeeekbar()V

    .line 721
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 722
    invoke-virtual {p0, v1}, Lcom/android/camera/ManualPhotoUI;->setResetLayoutVisibility(Z)V

    :goto_0
    return-void
.end method

.method public unInit()V
    .locals 2

    const-string v0, "CAM_ManualPhotoUI"

    const-string v1, "unInit"

    .line 274
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->removeContentContainer()V

    return-void
.end method
