.class public Lcom/android/camera/motosetting/setting/QuickDrawActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "QuickDrawActivity.java"


# static fields
.field private static final AUTO_ID:I = 0x0

.field private static final REAR_ID:I = 0x1

.field private static final SELFIE_ID:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CAM_QuickDrawActivity"


# instance fields
.field private coverLayout:Landroid/widget/RelativeLayout;

.field private isOpen:Z

.field private mSwitchSt:Landroid/widget/TextView;

.field private openLayout:Landroid/widget/RelativeLayout;

.field private openSwitch:Landroid/widget/Switch;

.field private quickDrawAnimationDrawable:Landroid/graphics/drawable/AnimationDrawable;

.field private quickDrawImage:Landroid/widget/ImageView;

.field private radioGroup:Landroid/widget/RadioGroup;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->isOpen:Z

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/Switch;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openSwitch:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->mSwitchSt:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)Landroid/widget/RadioGroup;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/motosetting/setting/QuickDrawActivity;I)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->changeFromIdtoValue(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private changeFromIdtoValue(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x2

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p0, 0x1

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x0

    .line 164
    :goto_0
    :pswitch_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x7f0902a8
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private changeFromValuetoId(Ljava/lang/String;)I
    .locals 1

    const p0, 0x7f0902aa

    if-eqz p1, :cond_2

    .line 129
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const p0, 0x7f0902a9

    goto :goto_0

    :cond_1
    const p0, 0x7f0902a8

    :cond_2
    :goto_0
    return p0
.end method

.method private initView()V
    .locals 3

    const v0, 0x7f0902c6

    .line 64
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openLayout:Landroid/widget/RelativeLayout;

    const v0, 0x7f0902ab

    .line 65
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->coverLayout:Landroid/widget/RelativeLayout;

    .line 66
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->bringToFront()V

    const v0, 0x7f090273

    .line 67
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->mSwitchSt:Landroid/widget/TextView;

    const v0, 0x7f090272

    .line 68
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openSwitch:Landroid/widget/Switch;

    const/4 v1, 0x0

    .line 69
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setClickable(Z)V

    const v0, 0x7f090161

    .line 70
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    const v0, 0x7f0902a4

    .line 72
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->quickDrawImage:Landroid/widget/ImageView;

    .line 73
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->quickDrawAnimationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    .line 74
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    const/16 v0, 0x3e9

    .line 76
    invoke-static {p0, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-direct {p0, v0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->changeFromValuetoId(Ljava/lang/String;)I

    move-result v0

    .line 79
    iget-object v2, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v2, v0}, Landroid/widget/RadioGroup;->check(I)V

    const/16 v0, 0xa

    .line 81
    invoke-static {p0, v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "on"

    .line 84
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->isOpen:Z

    goto :goto_0

    .line 86
    :cond_0
    iput-boolean v1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->isOpen:Z

    .line 88
    :goto_0
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->isOpen:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 89
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openSwitch:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {p0, v0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->enableRadioGroup(Landroid/widget/RadioGroup;)V

    goto :goto_1

    .line 92
    :cond_1
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {p0, v0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->disableRadioGroup(Landroid/widget/RadioGroup;)V

    .line 95
    :goto_1
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->mSwitchSt:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openSwitch:Landroid/widget/Switch;

    invoke-virtual {v1}, Landroid/widget/Switch;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 96
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120869

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 97
    :cond_2
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120868

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 95
    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->openLayout:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity$1;-><init>(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->radioGroup:Landroid/widget/RadioGroup;

    new-instance v1, Lcom/android/camera/motosetting/setting/QuickDrawActivity$2;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity$2;-><init>(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method public disableRadioGroup(Landroid/widget/RadioGroup;)V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->coverLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 170
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->coverLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->bringToFront()V

    move p0, v1

    .line 172
    :goto_0
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v0

    if-ge p0, v0, :cond_0

    .line 173
    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 174
    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enableRadioGroup(Landroid/widget/RadioGroup;)V
    .locals 2

    .line 179
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->coverLayout:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 180
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->bringToFront()V

    const/4 p0, 0x0

    .line 181
    :goto_0
    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v0

    if-ge p0, v0, :cond_0

    .line 182
    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 183
    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 37
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const p1, 0x7f0c001e

    .line 39
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    .line 40
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->initView()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 46
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    const-string p1, "CAM_QuickDrawActivity"

    const-string v0, "onOptionsItemSelected home, finish"

    .line 48
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    const p1, 0x7f010031

    const v0, 0x7f010033

    .line 50
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    const/4 p0, 0x1

    return p0

    .line 53
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 2

    const-string v0, "CAM_QuickDrawActivity"

    const-string v1, "onPause"

    .line 58
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    const v0, 0x7f010031

    const v1, 0x7f010033

    .line 60
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method
