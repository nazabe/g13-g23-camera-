.class public Lcom/android/camera/MediaSaveService;
.super Landroid/app/Service;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/MediaSaveService$LocalBinder;,
        Lcom/android/camera/MediaSaveService$MpoSaveTask;,
        Lcom/android/camera/MediaSaveService$OnMediaSavedListener;,
        Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;,
        Lcom/android/camera/MediaSaveService$ImageSaveTask;,
        Lcom/android/camera/MediaSaveService$RawImageSaveTask;,
        Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;,
        Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;,
        Lcom/android/camera/MediaSaveService$VideoSaveTask;,
        Lcom/android/camera/MediaSaveService$GifSaveTask;,
        Lcom/android/camera/MediaSaveService$Listener;
    }
.end annotation


# static fields
.field private static final SAVE_TASK_MEMORY_LIMIT:I

.field private static final SAVE_TASK_MEMORY_LIMIT_IN_MB:I

.field private static final TAG:Ljava/lang/String;

.field public static final VIDEO_BASE_URI:Ljava/lang/String; = "content://media/external/video/media"


# instance fields
.field private final mBinder:Landroid/os/IBinder;

.field private mListener:Lcom/android/camera/MediaSaveService$Listener;

.field private mMemoryUse:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 75
    invoke-static {}, Lcom/android/camera/util/PersistUtil;->getSaveTaskMemoryLimitInMb()I

    move-result v0

    sput v0, Lcom/android/camera/MediaSaveService;->SAVE_TASK_MEMORY_LIMIT_IN_MB:I

    mul-int/lit16 v0, v0, 0x400

    mul-int/lit16 v0, v0, 0x400

    .line 77
    sput v0, Lcom/android/camera/MediaSaveService;->SAVE_TASK_MEMORY_LIMIT:I

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CAM_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v1, Lcom/android/camera/MediaSaveService;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 80
    new-instance v0, Lcom/android/camera/MediaSaveService$LocalBinder;

    invoke-direct {v0, p0}, Lcom/android/camera/MediaSaveService$LocalBinder;-><init>(Lcom/android/camera/MediaSaveService;)V

    iput-object v0, p0, Lcom/android/camera/MediaSaveService;->mBinder:Landroid/os/IBinder;

    return-void
.end method

.method static synthetic access$022(Lcom/android/camera/MediaSaveService;J)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/android/camera/MediaSaveService;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/android/camera/MediaSaveService;->onQueueAvailable()V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 70
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static getMediaUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 727
    invoke-static {}, Lcom/android/camera/Storage;->getCameraMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "content://media/secret/video/media"

    .line 728
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "content://media/external/video/media"

    .line 730
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 732
    :goto_0
    invoke-static {}, Lcom/android/camera/util/ApiHelper;->isAndroidQOrHigher()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/android/camera/Storage;->getCameraMode()Z

    move-result v1

    if-nez v1, :cond_1

    .line 733
    invoke-static {p0, p1}, Lcom/android/camera/MediaSaveService;->getMediaVolumeName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 734
    sget-object p1, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "volumeName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    invoke-static {p0}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static getMediaVolumeName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 742
    :try_start_0
    invoke-static {p1}, Lcom/android/camera/MediaSaveService;->getStorageDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.provider.MediaStore"

    .line 744
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getExternalVolumeNames"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 746
    new-instance v1, Landroid/provider/MediaStore;

    invoke-direct {v1}, Landroid/provider/MediaStore;-><init>()V

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 747
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "volumeNames = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 749
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return-object v0

    :catch_0
    move-exception p0

    .line 755
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const-string p0, "external_primary"

    return-object p0
.end method

.method public static getStorageDirectory(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "/mnt/media_rw/"

    .line 761
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "/storage/"

    .line 762
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/4 v0, 0x6

    const-string v1, "/"

    .line 764
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 766
    :goto_0
    array-length v2, p0

    const/4 v3, -0x1

    if-ge v0, v2, :cond_2

    const-string v2, "storage"

    .line 767
    aget-object v4, p0, v0

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v3

    :goto_1
    if-ne v0, v3, :cond_3

    const/4 p0, 0x0

    return-object p0

    .line 775
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p0, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v0, 0x1

    aget-object v4, p0, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "emulated"

    .line 776
    aget-object v3, p0, v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 777
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x2

    aget-object p0, p0, v0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    return-object v2
.end method

.method private onQueueAvailable()V
    .locals 1

    .line 264
    iget-object p0, p0, Lcom/android/camera/MediaSaveService;->mListener:Lcom/android/camera/MediaSaveService$Listener;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/camera/MediaSaveService$Listener;->onQueueStatus(Z)V

    :cond_0
    return-void
.end method

.method private onQueueFull()V
    .locals 1

    .line 260
    iget-object p0, p0, Lcom/android/camera/MediaSaveService;->mListener:Lcom/android/camera/MediaSaveService$Listener;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lcom/android/camera/MediaSaveService$Listener;->onQueueStatus(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addClearsightImage([BLorg/codeaurora/snapcam/filter/GImage;Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;Ljava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v15, p0

    move-object/from16 v0, p7

    .line 208
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 209
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    const-string v1, "Cannot add image when the queue is full"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 212
    :cond_0
    new-instance v14, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    move-object v8, v0

    goto :goto_0

    .line 213
    :cond_1
    new-instance v1, Landroid/location/Location;

    invoke-direct {v1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    move-object v8, v1

    :goto_0
    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p13

    move-object/from16 v16, v14

    move-object/from16 v14, p12

    move-object/from16 v15, p14

    invoke-direct/range {v0 .. v15}, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;-><init>(Lcom/android/camera/MediaSaveService;[BLorg/codeaurora/snapcam/filter/GImage;Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;Ljava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Ljava/lang/String;)V

    move-object/from16 v0, p0

    .line 216
    iget-wide v1, v0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    move-object/from16 v3, p1

    array-length v3, v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    .line 217
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 218
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->onQueueFull()V

    :cond_2
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v1, v16

    .line 220
    invoke-virtual {v1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addGif(Ljava/lang/String;Landroid/content/ContentValues;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 7

    .line 250
    new-instance v6, Lcom/android/camera/MediaSaveService$GifSaveTask;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/MediaSaveService$GifSaveTask;-><init>(Lcom/android/camera/MediaSaveService;Ljava/lang/String;Landroid/content/ContentValues;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    invoke-virtual {v6, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addHEIFImageFromJpeg([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;ILjava/lang/String;)V
    .locals 17

    move-object/from16 v15, p0

    .line 191
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    const-string v1, "Cannot add image when the queue is full"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 195
    :cond_0
    new-instance v14, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v16, v14

    move-object/from16 v14, p13

    invoke-direct/range {v0 .. v14}, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;-><init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;ILjava/lang/String;)V

    .line 197
    iget-wide v0, v15, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, v15, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    .line 198
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 199
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->onQueueFull()V

    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v1, v16

    .line 201
    invoke-virtual {v1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v14, p0

    move-object/from16 v0, p5

    .line 154
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 155
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    const-string v1, "Cannot add image when the queue is full"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 158
    :cond_0
    new-instance v15, Lcom/android/camera/MediaSaveService$ImageSaveTask;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    move-object v6, v0

    goto :goto_0

    .line 159
    :cond_1
    new-instance v1, Landroid/location/Location;

    invoke-direct {v1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    move-object v6, v1

    :goto_0
    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p11

    move-object/from16 v12, p10

    move-object/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lcom/android/camera/MediaSaveService$ImageSaveTask;-><init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Ljava/lang/String;)V

    .line 162
    iget-wide v0, v14, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, v14, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    .line 163
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 164
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->onQueueFull()V

    :cond_2
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    .line 166
    invoke-virtual {v15, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addImage([BLjava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 13

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v12, "jpeg"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide/from16 v3, p3

    move-object/from16 v5, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    .line 228
    invoke-virtual/range {v0 .. v12}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    return-void
.end method

.method public addImage([BLjava/lang/String;Landroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 13

    .line 234
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v12, "jpeg"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-virtual/range {v0 .. v12}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    return-void
.end method

.method public addImageHidden(Landroid/graphics/Bitmap;Ljava/lang/String;JI)V
    .locals 0

    .line 170
    invoke-static {p1, p2, p3, p4, p5}, Lcom/android/camera/Storage;->addImageHidden(Landroid/graphics/Bitmap;Ljava/lang/String;JI)V

    return-void
.end method

.method public addMpoImage([B[B[BIILjava/lang/String;JLandroid/location/Location;ILcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    sget-object v0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    const-string v1, "Cannot add image when the queue is full"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 133
    :cond_0
    new-instance v13, Lcom/android/camera/MediaSaveService$MpoSaveTask;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-object/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v16, v13

    move-object/from16 v13, p12

    move-object v15, v14

    move-object/from16 v14, p13

    invoke-direct/range {v0 .. v14}, Lcom/android/camera/MediaSaveService$MpoSaveTask;-><init>(Lcom/android/camera/MediaSaveService;[B[B[BIILjava/lang/String;JLandroid/location/Location;ILcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez v15, :cond_1

    move-object/from16 v2, p2

    move v1, v0

    goto :goto_0

    .line 138
    :cond_1
    array-length v1, v15

    move-object/from16 v2, p2

    :goto_0
    array-length v2, v2

    add-int/2addr v1, v2

    move-object/from16 v2, p3

    array-length v2, v2

    add-int/2addr v1, v2

    int-to-long v1, v1

    move-object/from16 v3, p0

    .line 140
    iget-wide v4, v3, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    add-long/2addr v4, v1

    iput-wide v4, v3, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    .line 141
    invoke-virtual/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 142
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/MediaSaveService;->onQueueFull()V

    :cond_2
    new-array v0, v0, [Ljava/lang/Void;

    move-object/from16 v1, v16

    .line 144
    invoke-virtual {v1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addRawImage([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 174
    invoke-virtual {p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    sget-object p0, Lcom/android/camera/MediaSaveService;->TAG:Ljava/lang/String;

    const-string p1, "Cannot add image when the queue is full"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 178
    :cond_0
    new-instance v0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/camera/MediaSaveService$RawImageSaveTask;-><init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-wide p2, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    array-length p1, p1

    int-to-long v1, p1

    add-long/2addr p2, v1

    iput-wide p2, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    .line 181
    invoke-virtual {p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 182
    invoke-direct {p0}, Lcom/android/camera/MediaSaveService;->onQueueFull()V

    :cond_1
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 184
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public addVideo(Ljava/lang/String;JLandroid/content/ContentValues;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Landroid/content/Context;Landroid/net/Uri;)V
    .locals 11

    .line 242
    new-instance v10, Lcom/android/camera/MediaSaveService$VideoSaveTask;

    move-object v0, v10

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/android/camera/MediaSaveService$VideoSaveTask;-><init>(Lcom/android/camera/MediaSaveService;Ljava/lang/String;JLandroid/content/ContentValues;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Landroid/content/Context;Landroid/net/Uri;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {v10, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public isQueueFull()Z
    .locals 4

    .line 119
    iget-wide v0, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    sget p0, Lcom/android/camera/MediaSaveService;->SAVE_TASK_MEMORY_LIMIT:I

    int-to-long v2, p0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/android/camera/MediaSaveService;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public onCreate()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 115
    iput-wide v0, p0, Lcom/android/camera/MediaSaveService;->mMemoryUse:J

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public setListener(Lcom/android/camera/MediaSaveService$Listener;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/android/camera/MediaSaveService;->mListener:Lcom/android/camera/MediaSaveService$Listener;

    if-nez p1, :cond_0

    return-void

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p0

    invoke-interface {p1, p0}, Lcom/android/camera/MediaSaveService$Listener;->onQueueStatus(Z)V

    return-void
.end method

.method public updateImageLocation(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/location/Location;)V
    .locals 1

    .line 147
    new-instance v0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;-><init>(Lcom/android/camera/MediaSaveService;Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/location/Location;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    .line 148
    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
