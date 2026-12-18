.class public Lcom/android/camera/motosetting/setting/SettingActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingActivity.java"


# static fields
.field public static final PERMISSIONS_REQUEST_ACCESS_FINE_LOCATION:I = 0x1

.field public static final START_SETTING_ACTIVITY_REQUESTCODE:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CAM_SettingActivity"


# instance fields
.field private mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

.field private mBackBt:Landroid/widget/ImageView;

.field private mHandler:Landroid/os/Handler;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final mRunnable:Ljava/lang/Runnable;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 168
    new-instance v0, Lcom/android/camera/motosetting/setting/SettingActivity$1;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/setting/SettingActivity$1;-><init>(Lcom/android/camera/motosetting/setting/SettingActivity;)V

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/setting/SettingActivity;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->tv:Landroid/widget/TextView;

    return-object p0
.end method

.method private initView()V
    .locals 3

    .line 69
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "secure_camera"

    .line 71
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    :cond_0
    const v0, 0x7f0902b1

    .line 73
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f09022f

    .line 74
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->tv:Landroid/widget/TextView;

    .line 75
    new-instance v0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v0, p0, v2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView;)V

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    .line 76
    invoke-static {p0}, Lcom/android/camera/motosetting/utils/SettingUtils;->buildSettingsList(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->setData(Ljava/util/ArrayList;Z)V

    .line 77
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 79
    new-instance v1, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;

    iget-object v2, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {v1, v2, v0}, Lcom/android/camera/motosetting/adapter/SectionedSpanSizeLookup;-><init>(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;Landroidx/recyclerview/widget/GridLayoutManager;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    .line 80
    iget-object v1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 81
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 82
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method


# virtual methods
.method public OpenAppSetting(Landroid/content/Context;I)V
    .locals 4

    .line 160
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 161
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    .line 162
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 164
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 165
    invoke-virtual {p0, v0, p2}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public hasLocationPermission()Z
    .locals 1

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 112
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 94
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onActivityResult, requestCode = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_SettingActivity"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 96
    invoke-virtual {p0}, Lcom/android/camera/motosetting/setting/SettingActivity;->hasLocationPermission()Z

    move-result p1

    const/16 p2, 0x11

    if-eqz p1, :cond_0

    const-string p1, "on"

    .line 97
    invoke-static {p0, p2, p1}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "off"

    .line 99
    invoke-static {p0, p2, p1}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 102
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 44
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const p1, 0x7f0c00df

    .line 46
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    .line 51
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    .line 52
    invoke-direct {p0}, Lcom/android/camera/motosetting/setting/SettingActivity;->initView()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 58
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 60
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    const/4 p0, 0x1

    return p0

    .line 63
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    array-length p1, p3

    const/16 v0, 0x11

    const-string v1, "CAM_SettingActivity"

    if-lez p1, :cond_1

    const/4 p1, 0x0

    aget p3, p3, p1

    if-nez p3, :cond_1

    const-string p2, "Location permission is granted"

    .line 144
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {}, Lcom/android/camera/motosetting/utils/SettingUtils;->getCaptureModule()Lcom/android/camera/CaptureModule;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/camera/CaptureModule;->waitingLocationPermissionResult(Z)V

    const-string p1, "on"

    .line 146
    invoke-static {p0, v0, p1}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 147
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    goto :goto_0

    :cond_1
    const-string p1, "Location permission is denied"

    .line 149
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    invoke-static {}, Lcom/android/camera/motosetting/utils/SettingUtils;->getCaptureModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureModule;->waitingLocationPermissionResult(Z)V

    .line 151
    iget-object p1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->requestLocationDialog()V

    const-string p1, "off"

    .line 152
    invoke-static {p0, v0, p1}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    .line 153
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mAdapter:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->notifyChanged()V

    :goto_0
    return-void
.end method

.method public requestLocationPermission()V
    .locals 3

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 122
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "CAM_SettingActivity"

    const-string v2, "Request Location permission"

    .line 124
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-static {}, Lcom/android/camera/motosetting/utils/SettingUtils;->getCaptureModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/camera/CaptureModule;->waitingLocationPermissionResult(Z)V

    .line 126
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public restartSettingsActivity()V
    .locals 2

    .line 106
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public sendResetBroadcast()V
    .locals 2

    .line 133
    new-instance v0, Landroid/content/Intent;

    const-string v1, "RESET_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public showSecureStorageDeniedToast()V
    .locals 3

    .line 86
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->tv:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    :cond_1
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/android/camera/motosetting/setting/SettingActivity;->mRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
