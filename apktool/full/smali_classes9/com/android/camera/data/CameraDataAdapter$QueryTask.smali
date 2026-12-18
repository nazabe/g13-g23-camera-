.class Lcom/android/camera/data/CameraDataAdapter$QueryTask;
.super Landroid/os/AsyncTask;
.source "CameraDataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/CameraDataAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/content/ContentResolver;",
        "Ljava/lang/Void;",
        "Lcom/android/camera/data/LocalDataList;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/data/CameraDataAdapter;


# direct methods
.method private constructor <init>(Lcom/android/camera/data/CameraDataAdapter;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/data/CameraDataAdapter;Lcom/android/camera/data/CameraDataAdapter$1;)V
    .locals 0

    .line 321
    invoke-direct {p0, p1}, Lcom/android/camera/data/CameraDataAdapter$QueryTask;-><init>(Lcom/android/camera/data/CameraDataAdapter;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalDataList;
    .locals 12

    .line 332
    new-instance v0, Lcom/android/camera/data/LocalDataList;

    invoke-direct {v0}, Lcom/android/camera/data/LocalDataList;-><init>()V

    const-string v7, "bucket_id=?"

    .line 336
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 337
    sget-object v2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 338
    invoke-static {}, Lcom/android/camera/Storage;->getCameraMode()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v1, "content://media/secret/images/media"

    .line 339
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "content://media/secret/video/media"

    .line 340
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    :cond_0
    move-object v8, v2

    move-object v2, v1

    .line 342
    iget-object v1, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    invoke-static {}, Lcom/android/camera/Storage;->getPhoneDirectory()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/camera/data/CameraDataAdapter;->getBucketId(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 343
    invoke-static {}, Lcom/android/camera/Storage;->isSaveSDCard()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 344
    iget-object v1, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    invoke-static {}, Lcom/android/camera/Storage;->getExternalDirectory()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/camera/data/CameraDataAdapter;->getBucketId(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    :cond_1
    move-object v9, v1

    const/4 v10, 0x0

    .line 345
    aget-object v1, p1, v10

    sget-object v3, Lcom/android/camera/data/LocalMediaData$PhotoData;->QUERY_PROJECTION:[Ljava/lang/String;

    const/4 v6, 0x0

    move-object v4, v7

    move-object v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 359
    aget-object v1, p1, v10

    sget-object v3, Lcom/android/camera/data/LocalMediaData$VideoData;->QUERY_PROJECTION:[Ljava/lang/String;

    move-object v2, v8

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    if-eqz v11, :cond_2

    .line 366
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0xd

    .line 367
    invoke-interface {v11, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-nez v7, :cond_3

    .line 369
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    move-object v11, v2

    goto :goto_0

    :cond_2
    move-wide v5, v3

    :cond_3
    :goto_0
    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    if-eqz v1, :cond_5

    .line 375
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_5

    const/4 v7, 0x3

    .line 376
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    cmp-long v3, v7, v3

    if-nez v3, :cond_4

    .line 378
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    move-object v1, v2

    :cond_4
    move-wide v3, v7

    :cond_5
    cmp-long v3, v5, v3

    if-lez v3, :cond_6

    move-object v4, v11

    goto :goto_1

    :cond_6
    move-object v4, v1

    :goto_1
    if-eqz v4, :cond_8

    .line 384
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_8

    if-lez v3, :cond_7

    .line 386
    invoke-static {v4}, Lcom/android/camera/data/LocalMediaData$PhotoData;->buildFromCursor(Landroid/database/Cursor;)Lcom/android/camera/data/LocalMediaData$PhotoData;

    move-result-object v5

    goto :goto_2

    .line 387
    :cond_7
    invoke-static {v4}, Lcom/android/camera/data/LocalMediaData$VideoData;->buildFromCursor(Landroid/database/Cursor;)Lcom/android/camera/data/LocalMediaData$VideoData;

    move-result-object v5

    goto :goto_2

    :cond_8
    move-object v5, v2

    :goto_2
    if-nez v5, :cond_a

    if-gez v3, :cond_a

    if-eqz v11, :cond_9

    .line 392
    invoke-static {v11}, Lcom/android/camera/data/LocalMediaData$PhotoData;->buildFromCursor(Landroid/database/Cursor;)Lcom/android/camera/data/LocalMediaData$PhotoData;

    move-result-object v5

    :cond_9
    move-object v4, v11

    :cond_a
    if-eqz v5, :cond_b

    .line 399
    invoke-virtual {v0, v5}, Lcom/android/camera/data/LocalDataList;->add(Lcom/android/camera/data/LocalData;)V

    :cond_b
    if-eqz v11, :cond_c

    .line 402
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_c
    if-eqz v1, :cond_d

    .line 403
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_d
    if-eqz v4, :cond_e

    .line 404
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 481
    :cond_e
    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result v1

    if-nez v1, :cond_f

    invoke-static {}, Lcom/android/camera/Storage;->isNewSDCard()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/android/camera/Storage;->isSaveSDCard()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 482
    invoke-static {v10}, Lcom/android/camera/Storage;->setNewSDCard(Z)V

    .line 483
    invoke-static {}, Lcom/android/camera/Storage;->getExternalDbDirectory()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 485
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 488
    :try_start_0
    iget-object v3, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    invoke-static {v3}, Lcom/android/camera/data/CameraDataAdapter;->access$100(Lcom/android/camera/data/CameraDataAdapter;)Landroid/content/Context;

    move-result-object v3

    new-instance v4, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;

    invoke-direct {v4, p0, p1}, Lcom/android/camera/data/CameraDataAdapter$QueryTask$1;-><init>(Lcom/android/camera/data/CameraDataAdapter$QueryTask;[Landroid/content/ContentResolver;)V

    invoke-static {v3, v1, v2, v4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-string p1, "CAM_CameraDataAdapter"

    const-string v1, "QueryTask MediaScannerConnection.scanFile failed"

    .line 501
    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    :cond_f
    :goto_3
    invoke-virtual {v0}, Lcom/android/camera/data/LocalDataList;->size()I

    move-result p1

    if-eqz p1, :cond_10

    .line 506
    new-instance p1, Lcom/android/camera/data/LocalData$NewestFirstComparator;

    invoke-direct {p1}, Lcom/android/camera/data/LocalData$NewestFirstComparator;-><init>()V

    invoke-virtual {v0, p1}, Lcom/android/camera/data/LocalDataList;->sort(Ljava/util/Comparator;)V

    .line 508
    :cond_10
    iget-object p0, p0, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->this$0:Lcom/android/camera/data/CameraDataAdapter;

    invoke-static {p0, v0}, Lcom/android/camera/data/CameraDataAdapter;->access$200(Lcom/android/camera/data/CameraDataAdapter;Lcom/android/camera/data/LocalDataList;)V

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 321
    check-cast p1, [Landroid/content/ContentResolver;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->doInBackground([Landroid/content/ContentResolver;)Lcom/android/camera/data/LocalDataList;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Lcom/android/camera/data/LocalDataList;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 321
    check-cast p1, Lcom/android/camera/data/LocalDataList;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/CameraDataAdapter$QueryTask;->onPostExecute(Lcom/android/camera/data/LocalDataList;)V

    return-void
.end method
