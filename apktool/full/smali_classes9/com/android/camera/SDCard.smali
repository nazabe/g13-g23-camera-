.class public Lcom/android/camera/SDCard;
.super Ljava/lang/Object;
.source "SDCard.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SDCard"

.field private static final VOLUME_SDCARD_INDEX:I = 0x1

.field private static sSDCard:Lcom/android/camera/SDCard;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMediaBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mPath:Ljava/lang/String;

.field private mRawpath:Ljava/lang/String;

.field private mStorageManager:Landroid/os/storage/StorageManager;

.field private mVolume:Landroid/os/storage/StorageVolume;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/android/camera/SDCard;->mStorageManager:Landroid/os/storage/StorageManager;

    .line 52
    iput-object v0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    .line 53
    iput-object v0, p0, Lcom/android/camera/SDCard;->mPath:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Lcom/android/camera/SDCard;->mRawpath:Ljava/lang/String;

    .line 171
    new-instance v0, Lcom/android/camera/SDCard$1;

    invoke-direct {v0, p0}, Lcom/android/camera/SDCard$1;-><init>(Lcom/android/camera/SDCard;)V

    iput-object v0, p0, Lcom/android/camera/SDCard;->mMediaBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 123
    :try_start_0
    iput-object p1, p0, Lcom/android/camera/SDCard;->mContext:Landroid/content/Context;

    const-string v0, "storage"

    .line 124
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    iput-object v0, p0, Lcom/android/camera/SDCard;->mStorageManager:Landroid/os/storage/StorageManager;

    .line 125
    invoke-direct {p0}, Lcom/android/camera/SDCard;->initVolume()V

    .line 126
    invoke-direct {p0, p1}, Lcom/android/camera/SDCard;->registerMediaBroadcastreceiver(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "SDCard"

    const-string v0, "couldn\'t talk to MountService"

    .line 128
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/SDCard;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/android/camera/SDCard;->initVolume()V

    return-void
.end method

.method private getSDCardStorageState()Ljava/lang/String;
    .locals 0

    .line 118
    iget-object p0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initVolume()V
    .locals 6

    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    .line 140
    iget-object v1, p0, Lcom/android/camera/SDCard;->mStorageManager:Landroid/os/storage/StorageManager;

    invoke-virtual {v1}, Landroid/os/storage/StorageManager;->getVolumes()Ljava/util/List;

    move-result-object v1

    .line 141
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/VolumeInfo;

    .line 142
    invoke-virtual {v3}, Landroid/os/storage/VolumeInfo;->getDisk()Landroid/os/storage/DiskInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Landroid/os/storage/VolumeInfo;->getDisk()Landroid/os/storage/DiskInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/storage/DiskInfo;->isSd()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 143
    invoke-virtual {v3}, Landroid/os/storage/VolumeInfo;->getState()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_3

    .line 149
    iget-object v1, p0, Lcom/android/camera/SDCard;->mStorageManager:Landroid/os/storage/StorageManager;

    invoke-virtual {v1}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v1

    .line 150
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageVolume;

    .line 153
    invoke-virtual {v2}, Landroid/os/storage/VolumeInfo;->getPath()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Landroid/os/storage/VolumeInfo;->getPath()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getPathFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 154
    iput-object v3, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    .line 159
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initVolume---mVolume "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SDCard"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iput-object v0, p0, Lcom/android/camera/SDCard;->mPath:Ljava/lang/String;

    .line 161
    iput-object v0, p0, Lcom/android/camera/SDCard;->mRawpath:Ljava/lang/String;

    return-void
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 1

    .line 108
    sget-object v0, Lcom/android/camera/SDCard;->sSDCard:Lcom/android/camera/SDCard;

    if-nez v0, :cond_0

    .line 109
    new-instance v0, Lcom/android/camera/SDCard;

    invoke-direct {v0, p0}, Lcom/android/camera/SDCard;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/camera/SDCard;->sSDCard:Lcom/android/camera/SDCard;

    :cond_0
    return-void
.end method

.method public static declared-synchronized instance()Lcom/android/camera/SDCard;
    .locals 2

    const-class v0, Lcom/android/camera/SDCard;

    monitor-enter v0

    .line 114
    :try_start_0
    sget-object v1, Lcom/android/camera/SDCard;->sSDCard:Lcom/android/camera/SDCard;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private registerMediaBroadcastreceiver(Landroid/content/Context;)V
    .locals 2

    .line 165
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.MEDIA_MOUNTED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_UNMOUNTED"

    .line 166
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "file"

    .line 167
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 168
    iget-object p0, p0, Lcom/android/camera/SDCard;->mMediaBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public getDirectory()Ljava/lang/String;
    .locals 4

    .line 67
    iget-object v0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SDCard;->mPath:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 71
    iget-object v0, p0, Lcom/android/camera/SDCard;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    .line 74
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    .line 75
    aget-object v2, v0, v1

    if-nez v2, :cond_1

    goto :goto_1

    .line 76
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 77
    iget-object v3, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 78
    iput-object v2, p0, Lcom/android/camera/SDCard;->mPath:Ljava/lang/String;

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 84
    :cond_3
    :goto_2
    iget-object p0, p0, Lcom/android/camera/SDCard;->mPath:Ljava/lang/String;

    return-object p0
.end method

.method public getRawDirectory()Ljava/lang/String;
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 101
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SDCard;->mRawpath:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/DCIM/Camera/raw"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/SDCard;->mRawpath:Ljava/lang/String;

    .line 104
    :cond_1
    iget-object p0, p0, Lcom/android/camera/SDCard;->mRawpath:Ljava/lang/String;

    return-object p0
.end method

.method public getSdRootDirectory()Ljava/lang/String;
    .locals 2

    .line 88
    iget-object p0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 91
    :cond_0
    invoke-virtual {p0}, Landroid/os/storage/StorageVolume;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSdRootDirectory = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDCard"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public isWriteable()Z
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/android/camera/SDCard;->mVolume:Landroid/os/storage/StorageVolume;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 59
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/SDCard;->getSDCardStorageState()Ljava/lang/String;

    move-result-object p0

    const-string v0, "mounted"

    .line 60
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method
