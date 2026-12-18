.class public Lcom/android/camera/PermissionsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "PermissionsActivity.java"


# static fields
.field private static PERMISSION_REQUEST_CODE:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_ActivityPermissions"


# instance fields
.field private mCriticalPermissionDenied:Z

.field private mFlagHasCameraPermission:Z

.field private mFlagHasInternetPermission:Z

.field private mFlagHasMicrophonePermission:Z

.field private mFlagHasStoragePermission:Z

.field private mIndexPermissionRequestCamera:I

.field private mIndexPermissionRequestInternet:I

.field private mIndexPermissionRequestLocation:I

.field private mIndexPermissionRequestMicrophone:I

.field private mIndexPermissionRequestStorageRead:I

.field private mIndexPermissionRequestStorageWrite:I

.field private mIntent:Landroid/content/Intent;

.field private mIsReturnResult:Z

.field private mNumPermissionsToRequest:I

.field private mShouldRequestCameraPermission:Z

.field private mShouldRequestInternetPermission:Z

.field private mShouldRequestLocationPermission:Z

.field private mShouldRequestMicrophonePermission:Z

.field private mShouldRequestStoragePermission:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private buildPermissionsRequest()V
    .locals 4

    .line 147
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    new-array v0, v0, [Ljava/lang/String;

    .line 150
    iget-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestCameraPermission:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const-string v1, "android.permission.CAMERA"

    .line 151
    aput-object v1, v0, v3

    .line 152
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestCamera:I

    move v3, v2

    .line 155
    :cond_0
    iget-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestMicrophonePermission:Z

    if-eqz v1, :cond_1

    const-string v1, "android.permission.RECORD_AUDIO"

    .line 156
    aput-object v1, v0, v3

    .line 157
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestMicrophone:I

    add-int/lit8 v3, v3, 0x1

    .line 160
    :cond_1
    iget-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestInternetPermission:Z

    if-eqz v1, :cond_2

    const-string v1, "android.permission.INTERNET"

    .line 161
    aput-object v1, v0, v3

    .line 162
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestInternet:I

    add-int/lit8 v3, v3, 0x1

    .line 165
    :cond_2
    iget-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestStoragePermission:Z

    if-eqz v1, :cond_3

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 166
    aput-object v1, v0, v3

    .line 168
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestStorageWrite:I

    add-int/lit8 v3, v3, 0x1

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 170
    aput-object v1, v0, v3

    .line 172
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestStorageRead:I

    add-int/2addr v3, v2

    .line 176
    :cond_3
    iget-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestLocationPermission:Z

    if-eqz v1, :cond_4

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 177
    aput-object v1, v0, v3

    .line 179
    iput v3, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestLocation:I

    .line 183
    :cond_4
    :try_start_0
    sget v1, Lcom/android/camera/PermissionsActivity;->PERMISSION_REQUEST_CODE:I

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 185
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private checkPermissions()V
    .locals 2

    const-string v0, "CAM_ActivityPermissions"

    const-string v1, "checkPermissions"

    .line 98
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "android.permission.CAMERA"

    .line 99
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 101
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    .line 102
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestCameraPermission:Z

    goto :goto_0

    .line 104
    :cond_0
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasCameraPermission:Z

    :goto_0
    const-string v0, "android.permission.INTERNET"

    .line 115
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 117
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    .line 118
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestInternetPermission:Z

    goto :goto_1

    .line 120
    :cond_1
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasInternetPermission:Z

    :goto_1
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 123
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 125
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 130
    :cond_2
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasStoragePermission:Z

    goto :goto_3

    .line 127
    :cond_3
    :goto_2
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    .line 128
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestStoragePermission:Z

    :goto_3
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 133
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_4

    .line 135
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    .line 136
    iput-boolean v1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestLocationPermission:Z

    .line 139
    :cond_4
    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    if-eqz v0, :cond_5

    .line 140
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->buildPermissionsRequest()V

    goto :goto_4

    .line 142
    :cond_5
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->handlePermissionsSuccess()V

    :goto_4
    return-void
.end method

.method private handlePermissionsFailure()V
    .locals 3

    .line 273
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200fd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 274
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1201b1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/camera/PermissionsActivity$2;

    invoke-direct {v1, p0}, Lcom/android/camera/PermissionsActivity$2;-><init>(Lcom/android/camera/PermissionsActivity;)V

    .line 275
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 284
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120162

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/camera/PermissionsActivity$1;

    invoke-direct {v2, p0}, Lcom/android/camera/PermissionsActivity$1;-><init>(Lcom/android/camera/PermissionsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 291
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private handlePermissionsSuccess()V
    .locals 3

    const-string v0, "CAM_ActivityPermissions"

    const-string v1, "start CameraActivity."

    .line 253
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    const-class v1, Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_1

    .line 255
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->setRequestPermissionShow()V

    const/4 v0, 0x1

    .line 256
    iput-boolean v0, p0, Lcom/android/camera/PermissionsActivity;->mIsReturnResult:Z

    .line 257
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    const-string v2, "preIntent"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    iput-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 261
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    const/high16 v1, 0x2000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 262
    iget-object v0, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 263
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 265
    iput-boolean v0, p0, Lcom/android/camera/PermissionsActivity;->mIsReturnResult:Z

    .line 266
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 267
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 268
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    return-void
.end method

.method private setRequestPermissionShow()V
    .locals 2

    const-string v0, "CAM_ActivityPermissions"

    const-string v1, "setRequestPermissionShow"

    .line 295
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    const-string v1, "request_permission"

    .line 297
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 299
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    .line 300
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 301
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 48
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "CAM_ActivityPermissions"

    const-string v0, "onCreate"

    .line 49
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/PermissionsActivity;->mIntent:Landroid/content/Intent;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mIsReturnResult:Z

    .line 52
    iget-boolean v0, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    if-nez v0, :cond_0

    .line 53
    iput p1, p0, Lcom/android/camera/PermissionsActivity;->mNumPermissionsToRequest:I

    .line 54
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->checkPermissions()V

    goto :goto_0

    .line 56
    :cond_0
    iput-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 86
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    const-string p0, "CAM_ActivityPermissions"

    const-string v0, "onDestroy"

    .line 87
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 92
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string p0, "CAM_ActivityPermissions"

    const-string p1, "onNewIntent"

    .line 93
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 80
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    const-string p0, "CAM_ActivityPermissions"

    const-string v0, "onPause"

    .line 81
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    const-string p1, "CAM_ActivityPermissions"

    const-string p2, "onRequestPermissionsResult"

    .line 192
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestCameraPermission:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    .line 194
    array-length p1, p3

    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestCamera:I

    add-int/lit8 v1, v0, 0x1

    if-lt p1, v1, :cond_0

    aget p1, p3, v0

    if-nez p1, :cond_0

    .line 197
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasCameraPermission:Z

    goto :goto_0

    .line 199
    :cond_0
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    .line 202
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestMicrophonePermission:Z

    if-eqz p1, :cond_3

    .line 203
    array-length p1, p3

    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestMicrophone:I

    add-int/lit8 v1, v0, 0x1

    if-lt p1, v1, :cond_2

    aget p1, p3, v0

    if-nez p1, :cond_2

    .line 206
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasMicrophonePermission:Z

    goto :goto_1

    .line 208
    :cond_2
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    goto :goto_1

    .line 211
    :cond_3
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasMicrophonePermission:Z

    .line 213
    :goto_1
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestInternetPermission:Z

    if-eqz p1, :cond_5

    .line 214
    array-length p1, p3

    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestInternet:I

    add-int/lit8 v1, v0, 0x1

    if-lt p1, v1, :cond_4

    aget p1, p3, v0

    if-nez p1, :cond_4

    .line 217
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasInternetPermission:Z

    goto :goto_2

    .line 219
    :cond_4
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    .line 222
    :cond_5
    :goto_2
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestStoragePermission:Z

    if-eqz p1, :cond_7

    .line 223
    array-length p1, p3

    iget v0, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestStorageRead:I

    add-int/lit8 v1, v0, 0x1

    if-lt p1, v1, :cond_6

    iget p1, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestStorageWrite:I

    aget p1, p3, p1

    if-nez p1, :cond_6

    aget p1, p3, v0

    if-nez p1, :cond_6

    .line 228
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasStoragePermission:Z

    goto :goto_3

    .line 230
    :cond_6
    iput-boolean p2, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    .line 234
    :cond_7
    :goto_3
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mShouldRequestLocationPermission:Z

    if-eqz p1, :cond_8

    .line 235
    array-length p1, p3

    iget p2, p0, Lcom/android/camera/PermissionsActivity;->mIndexPermissionRequestLocation:I

    add-int/lit8 v0, p2, 0x1

    if-lt p1, v0, :cond_8

    aget p1, p3, p2

    .line 244
    :cond_8
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasCameraPermission:Z

    if-eqz p1, :cond_9

    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasMicrophonePermission:Z

    if-eqz p1, :cond_9

    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mFlagHasStoragePermission:Z

    if-eqz p1, :cond_9

    .line 246
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->handlePermissionsSuccess()V

    goto :goto_4

    .line 247
    :cond_9
    iget-boolean p1, p0, Lcom/android/camera/PermissionsActivity;->mCriticalPermissionDenied:Z

    if-eqz p1, :cond_a

    .line 248
    invoke-direct {p0}, Lcom/android/camera/PermissionsActivity;->handlePermissionsFailure()V

    :cond_a
    :goto_4
    return-void
.end method

.method public onRestart()V
    .locals 1

    .line 74
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    const-string p0, "CAM_ActivityPermissions"

    const-string v0, "onRestart"

    .line 75
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 62
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    const-string p0, "CAM_ActivityPermissions"

    const-string v0, "onResume"

    .line 63
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 68
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const-string p0, "CAM_ActivityPermissions"

    const-string v0, "onStart"

    .line 69
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
