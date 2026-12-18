.class public Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;
.super Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;
.source "SettingEntityAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter<",
        "Lcom/android/camera/motosetting/adapter/HeaderHolder;",
        "Lcom/android/camera/motosetting/adapter/DescHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "CAM_SettingEntityAdapter"


# instance fields
.field public allTagList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;",
            ">;"
        }
    .end annotation
.end field

.field private isSecureCamera:Z

.field private final listener:Landroid/view/View$OnClickListener;

.field private mContext:Landroid/content/Context;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private misOpenBooleanMap:Landroid/util/SparseBooleanArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 107
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->isSecureCamera:Z

    .line 51
    new-instance v0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->listener:Landroid/view/View$OnClickListener;

    .line 108
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    .line 109
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 110
    new-instance p1, Landroid/util/SparseBooleanArray;

    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    .line 111
    iput-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/util/SparseBooleanArray;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->showAnimation(ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/content/Context;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onSecendarySettingsClick(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->resetSparseBooleanArray()V

    return-void
.end method

.method private frontResolutionDialog()V
    .locals 5

    .line 415
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 416
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 417
    :goto_0
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v2, 0x1f5

    invoke-static {v1, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ratio_16_9"

    .line 419
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 420
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12087d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v2, "ratio_full"

    .line 421
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 422
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12087e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 424
    :cond_2
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12087c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 427
    :goto_1
    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12087b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 429
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const v4, 0x7f130154

    invoke-direct {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 430
    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f120883

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 431
    new-instance v3, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;

    invoke-direct {v3, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$7;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v2, v1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x7f0c004a

    .line 442
    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 443
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12087a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$8;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$8;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 450
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private onSecendarySettingsClick(I)V
    .locals 3

    const/4 v0, 0x5

    if-eq p1, v0, :cond_4

    const/4 v0, 0x7

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/16 v0, 0xa

    if-eq p1, v0, :cond_2

    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    .line 334
    const-class v0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 357
    :pswitch_0
    new-instance p1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p1, v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 358
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 365
    :pswitch_1
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->resetSettingsDialog()V

    goto :goto_0

    .line 340
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 341
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 361
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->playToturial()V

    goto :goto_0

    .line 344
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->savePathDialog()V

    goto :goto_0

    .line 350
    :cond_2
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const-class v2, Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 351
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 336
    :cond_3
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const-class v2, Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 337
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 347
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->frontResolutionDialog()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private playToturial()V
    .locals 3

    .line 373
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v1, 0x12

    const-string v2, "on"

    invoke-static {v0, v1, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 374
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private resetSettingsDialog()V
    .locals 3

    .line 378
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const v2, 0x7f130154

    invoke-direct {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 379
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120852

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f0c0049

    .line 380
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 381
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120879

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;

    invoke-direct {v2, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$5;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 394
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12087a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$6;

    invoke-direct {v2, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$6;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 401
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private resetSparseBooleanArray()V
    .locals 4

    .line 406
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_0

    return-void

    .line 407
    :cond_0
    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 409
    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private savePathDialog()V
    .locals 5

    .line 455
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 456
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 458
    :goto_0
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120888

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    .line 459
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120889

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 460
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const v4, 0x7f130154

    invoke-direct {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 461
    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f12088b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 462
    new-instance v3, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$9;

    invoke-direct {v3, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$9;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v2, v1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 473
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12087a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$10;

    invoke-direct {v1, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$10;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 479
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showAnimation(ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V
    .locals 5

    .line 63
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x2

    const-string v2, "scaleY"

    if-eqz p1, :cond_0

    .line 66
    iget-object v3, p2, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    new-array v4, v1, [F

    fill-array-data v4, :array_0

    invoke-static {v3, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 67
    iget-object v4, p2, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    invoke-static {v4, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    goto :goto_0

    .line 69
    :cond_0
    iget-object v3, p2, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    new-array v4, v1, [F

    fill-array-data v4, :array_2

    invoke-static {v3, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 70
    iget-object v4, p2, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    new-array v1, v1, [F

    fill-array-data v1, :array_3

    invoke-static {v4, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 73
    :goto_0
    new-instance v2, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V

    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 p0, 0x118

    .line 102
    invoke-virtual {v0, p0, p1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 103
    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 104
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method


# virtual methods
.method protected getItemCountForSection(I)I
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget-object v0, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    .line 132
    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_0

    move v0, v1

    .line 135
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget-object p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/camera/motosetting/utils/SettingUtils;->isEmpty(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    return v1
.end method

.method protected getSectionCount()I
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/camera/motosetting/utils/SettingUtils;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_0
    return p0
.end method

.method protected hasFooterInSection(I)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public notifyChanged()V
    .locals 0

    .line 115
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected bridge synthetic onBindItemViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V
    .locals 0

    .line 42
    check-cast p1, Lcom/android/camera/motosetting/adapter/DescHolder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onBindItemViewHolder(Lcom/android/camera/motosetting/adapter/DescHolder;II)V

    return-void
.end method

.method protected onBindItemViewHolder(Lcom/android/camera/motosetting/adapter/DescHolder;II)V
    .locals 8

    .line 190
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget-object v0, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBindItemViewHolder section = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", position = "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", ID = "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_SettingEntityAdapter"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descLinear:Landroid/widget/RelativeLayout;

    new-instance p3, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;

    invoke-direct {p3, p0, p1, v0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$3;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;Lcom/android/camera/motosetting/adapter/DescHolder;Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    const/16 p3, 0x23

    const/16 v1, 0x15

    const/4 v2, 0x6

    const-string v3, "on"

    const/4 v4, 0x0

    if-eqz p2, :cond_f

    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 235
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/DescHolder;->clearHolderView()V

    .line 236
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 237
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 238
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    const/4 v5, 0x7

    if-ne p2, v5, :cond_4

    .line 240
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v5, 0x2bd

    invoke-static {p2, v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    .line 242
    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v6, 0x2be

    invoke-static {v5, v6}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    if-eqz p2, :cond_1

    .line 245
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v5, :cond_1

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 246
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120876

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    :cond_1
    const-string v6, "off"

    if-eqz p2, :cond_2

    .line 247
    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    if-eqz v5, :cond_2

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 248
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120878

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    :cond_2
    if-eqz p2, :cond_3

    .line 249
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    if-eqz v5, :cond_3

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 250
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120875

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    .line 252
    :cond_3
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120877

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    :cond_4
    const/4 v5, 0x5

    const/4 v6, 0x1

    if-ne p2, v5, :cond_9

    .line 256
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2, v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 257
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 258
    :cond_5
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const/16 v5, 0x1f5

    invoke-static {p2, v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const-string v5, "ratio_16_9"

    .line 260
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 261
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v5, 0x7f12087d

    invoke-virtual {p2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_6
    const-string v5, "ratio_full"

    .line 262
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 263
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v5, 0x7f12087e

    invoke-virtual {p2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 265
    :cond_7
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v5, 0x7f12087c

    invoke-virtual {p2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 267
    :goto_0
    iget-object v5, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    if-nez v6, :cond_8

    .line 268
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v6, 0x7f12087b

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 267
    :cond_8
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    :cond_9
    const/16 v5, 0x10

    if-ne p2, v5, :cond_e

    .line 272
    invoke-static {}, Lcom/android/camera/SDCard;->instance()Lcom/android/camera/SDCard;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SDCard;->isWriteable()Z

    move-result p2

    if-eqz p2, :cond_c

    iget-boolean p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->isSecureCamera:Z

    if-nez p2, :cond_c

    .line 273
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descLinear:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v6}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 274
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descLinear:Landroid/widget/RelativeLayout;

    const v6, 0x7f080578

    invoke-virtual {p2, v6}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 276
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2, v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_a

    .line 277
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    goto :goto_1

    :cond_a
    move p2, v4

    .line 278
    :goto_1
    iget-object v5, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    if-nez p2, :cond_b

    .line 279
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v6, 0x7f120888

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    .line 280
    :cond_b
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v6, 0x7f120889

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 278
    :goto_2
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    .line 282
    :cond_c
    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/DescHolder;->clearHolderView()V

    .line 283
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 284
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 285
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->bringToFront()V

    .line 286
    iget-boolean p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->isSecureCamera:Z

    if-eqz p2, :cond_d

    .line 287
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v6}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 288
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    new-instance v5, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$4;

    invoke-direct {v5, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$4;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {p2, v5}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 295
    :cond_d
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 297
    :goto_3
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descLinear:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 298
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    if-eqz p2, :cond_16

    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    .line 301
    :cond_e
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descDescView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    .line 210
    :cond_f
    :goto_4
    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/DescHolder;->clearHolderView()V

    .line 211
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    const/16 v5, 0x17

    if-ne p2, v5, :cond_10

    .line 212
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleDescView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 214
    iget-object v5, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleDescView:Landroid/widget/TextView;

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    :cond_10
    if-ne p2, v2, :cond_14

    .line 216
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SettingsManager;->getCurrentModuleProxyIndex()I

    move-result p2

    if-eq p2, v1, :cond_11

    .line 217
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SettingsManager;->getCurrentModuleProxyIndex()I

    move-result p2

    if-ne p2, p3, :cond_14

    .line 218
    :cond_11
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 219
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    if-eqz p2, :cond_12

    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    :cond_12
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    if-eqz p2, :cond_13

    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    :cond_13
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v5, 0x50

    .line 222
    iput v5, p2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 223
    iget v6, p2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int/2addr v6, v5

    iput v6, p2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 224
    iget-object v5, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {v5, p2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 226
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->bringToFront()V

    .line 227
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descCover:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 228
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descLinear:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, v4}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    goto :goto_5

    .line 230
    :cond_14
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 231
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    if-eqz p2, :cond_15

    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    :cond_15
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    if-eqz p2, :cond_16

    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descSingleTitleView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    :cond_16
    :goto_5
    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIcon:I

    if-eqz p2, :cond_17

    iget p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    const/16 v5, 0x12

    if-ge p2, v5, :cond_17

    .line 306
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descIconView:Landroid/widget/ImageView;

    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 307
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descIconView:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIcon:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    .line 310
    :cond_17
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descIconView:Landroid/widget/ImageView;

    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 311
    iget-object p2, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->descIconView:Landroid/widget/ImageView;

    const v5, 0x106000d

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 314
    :goto_6
    iget-object p2, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagChecked:Ljava/lang/String;

    if-eqz p2, :cond_1b

    const-string v5, ""

    .line 315
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    .line 316
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    iget v5, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    invoke-static {p0, v5}, Lcom/android/camera/motosetting/utils/SettingUtils;->getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    .line 317
    iget-object v5, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    invoke-virtual {v5, v4}, Landroid/widget/Switch;->setVisibility(I)V

    if-eqz p0, :cond_18

    move-object p2, p0

    .line 321
    :cond_18
    iget p0, v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    if-ne p0, v2, :cond_1a

    .line 322
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentModuleProxyIndex()I

    move-result p0

    if-eq p0, v1, :cond_19

    .line 323
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentModuleProxyIndex()I

    move-result p0

    if-ne p0, p3, :cond_1a

    :cond_19
    move-object p2, v3

    .line 326
    :cond_1a
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_7

    .line 328
    :cond_1b
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/DescHolder;->toggleButton:Landroid/widget/Switch;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/Switch;->setVisibility(I)V

    :goto_7
    return-void
.end method

.method protected onBindSectionFooterViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 0
    return-void
.end method

.method protected bridge synthetic onBindSectionHeaderViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 42
    check-cast p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onBindSectionHeaderViewHolder(Lcom/android/camera/motosetting/adapter/HeaderHolder;I)V

    return-void
.end method

.method protected onBindSectionHeaderViewHolder(Lcom/android/camera/motosetting/adapter/HeaderHolder;I)V
    .locals 4

    const/4 v0, 0x0

    .line 161
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V

    .line 162
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->setTag(Z)V

    .line 163
    invoke-virtual {p1, p2}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->setSectionPosition(I)V

    .line 165
    iget-object v1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleLayout:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->listener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget v3, v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsName:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget v3, v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsDesc:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    iget v2, v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsIcon:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 169
    iget-object v1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->openView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x7f0801be

    goto :goto_0

    :cond_0
    const v2, 0x7f0801bd

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 172
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->misOpenBooleanMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 173
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 174
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 176
    :cond_1
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 177
    iget-object p0, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method protected bridge synthetic onCreateItemViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onCreateItemViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/DescHolder;

    move-result-object p0

    return-object p0
.end method

.method protected onCreateItemViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/DescHolder;
    .locals 2

    .line 156
    new-instance p2, Lcom/android/camera/motosetting/adapter/DescHolder;

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00de

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/adapter/DescHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method protected onCreateSectionFooterViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected bridge synthetic onCreateSectionHeaderViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->onCreateSectionHeaderViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/HeaderHolder;

    move-result-object p0

    return-object p0
.end method

.method protected onCreateSectionHeaderViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/HeaderHolder;
    .locals 2

    .line 145
    new-instance p2, Lcom/android/camera/motosetting/adapter/HeaderHolder;

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00e1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/android/camera/motosetting/adapter/HeaderHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public requestLocationDialog()V
    .locals 3

    .line 483
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    const v2, 0x7f130154

    invoke-direct {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 484
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1207f5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f0c0048

    .line 485
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 486
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1207f2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;

    invoke-direct {v2, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$11;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 494
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1207f3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$12;

    invoke-direct {v2, p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$12;-><init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 501
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public setData(Ljava/util/ArrayList;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;",
            ">;Z)V"
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->allTagList:Ljava/util/ArrayList;

    .line 120
    iput-boolean p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->isSecureCamera:Z

    .line 121
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method
