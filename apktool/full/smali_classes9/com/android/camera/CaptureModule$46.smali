.class Lcom/android/camera/CaptureModule$46;
.super Lcom/android/camera/CaptureModule$ImageAvailableListener;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->setUpCameraOutputs(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 5249
    iput-object p1, p0, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Lcom/android/camera/CaptureModule$ImageAvailableListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 23

    move-object/from16 v1, p0

    .line 5252
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$10200(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 5253
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    :cond_0
    const-string v0, "CAM_CaptureModule"

    .line 5255
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "image available for cam.mIntentMode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$10300(Lcom/android/camera/CaptureModule;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mAppLongShotGet = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$9300(Lcom/android/camera/CaptureModule;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5256
    invoke-virtual/range {p1 .. p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v3

    .line 5257
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5258
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9308(Lcom/android/camera/CaptureModule;)I

    .line 5260
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1308(Lcom/android/camera/CaptureModule;)I

    .line 5263
    :cond_1
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9300(Lcom/android/camera/CaptureModule;)I

    move-result v4

    .line 5266
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v5, 0x0

    if-le v4, v0, :cond_2

    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5267
    invoke-virtual {v3}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v6

    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8900(Lcom/android/camera/CaptureModule;)J

    move-result-wide v8

    cmp-long v0, v6, v8

    if-lez v0, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v5

    .line 5271
    :goto_0
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/16 v6, 0x14

    if-ne v4, v6, :cond_3

    .line 5272
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6, v5}, Lcom/android/camera/CaptureModule;->access$902(Lcom/android/camera/CaptureModule;Z)Z

    .line 5273
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6, v2}, Lcom/android/camera/CaptureModule;->access$10402(Lcom/android/camera/CaptureModule;Z)Z

    .line 5274
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6, v5}, Lcom/android/camera/CaptureModule;->access$9302(Lcom/android/camera/CaptureModule;I)I

    .line 5275
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/camera/CaptureUI;->hideLongShotToast()V

    .line 5276
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6, v5}, Lcom/android/camera/CaptureModule;->access$802(Lcom/android/camera/CaptureModule;I)I

    .line 5277
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 5280
    :cond_3
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$10500(Lcom/android/camera/CaptureModule;)Z

    move-result v6

    if-nez v6, :cond_5

    sget-boolean v6, Lcom/android/camera/util/CameraUtil;->isPictureAndRecording:Z

    if-nez v6, :cond_5

    .line 5281
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v2, v6, Lcom/android/camera/CaptureModule;->mImageReceived:Z

    .line 5282
    iget-boolean v7, v6, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v7, :cond_4

    iget-boolean v6, v6, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    if-eqz v6, :cond_4

    const-string v6, "CAM_CaptureModule"

    .line 5283
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onImageAvailable mLongshoting = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v8}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5284
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v5, v6, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 5285
    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v6

    iget-object v7, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v7}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v7

    xor-int/2addr v7, v2

    invoke-virtual {v6, v7}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 5286
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 5287
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 5289
    :cond_4
    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    :cond_5
    if-nez v0, :cond_17

    .line 5291
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$10600(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_7

    .line 5296
    :cond_6
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v5}, Lcom/android/camera/CaptureModule;->access$10702(Lcom/android/camera/CaptureModule;Z)Z

    .line 5297
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    new-instance v6, Lcom/android/camera/CaptureModule$NamedImages;

    invoke-direct {v6}, Lcom/android/camera/CaptureModule$NamedImages;-><init>()V

    invoke-static {v0, v6}, Lcom/android/camera/CaptureModule;->access$5802(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$NamedImages;)Lcom/android/camera/CaptureModule$NamedImages;

    const/4 v6, 0x0

    .line 5300
    :try_start_0
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v0

    iget-object v7, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    iget-wide v7, v7, Lcom/android/camera/CaptureModule;->mCaptureStartTime:J

    invoke-virtual {v0, v7, v8}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 5301
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 5303
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    move-object v0, v6

    :goto_1
    if-nez v0, :cond_7

    move-object v7, v6

    goto :goto_2

    .line 5305
    :cond_7
    iget-object v7, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    :goto_2
    if-nez v0, :cond_8

    const-wide/16 v8, -0x1

    goto :goto_3

    .line 5306
    :cond_8
    iget-wide v8, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_3
    move-wide v13, v8

    .line 5307
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, v3}, Lcom/android/camera/CaptureModule;->access$10000(Lcom/android/camera/CaptureModule;Landroid/media/Image;)[B

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, "CAM_CaptureModule"

    const-string v1, "bytes is null!"

    .line 5309
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5313
    :cond_9
    iget-object v8, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v8}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v8

    new-instance v9, Lcom/android/camera/CaptureModule$46$1;

    invoke-direct {v9, v1}, Lcom/android/camera/CaptureModule$46$1;-><init>(Lcom/android/camera/CaptureModule$46;)V

    invoke-virtual {v8, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5323
    invoke-static {v0}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v8

    .line 5324
    invoke-static {v8}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v9

    .line 5326
    sget v10, Lcom/android/camera/exif/ExifInterface;->TAG_SOFTWARE:I

    const-string v11, " "

    invoke-virtual {v8, v10, v11}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5327
    sget v10, Lcom/android/camera/exif/ExifInterface;->TAG_ARTIST:I

    const-string v11, " "

    invoke-virtual {v8, v10, v11}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5328
    sget v10, Lcom/android/camera/exif/ExifInterface;->TAG_COPYRIGHT:I

    const-string v11, " "

    invoke-virtual {v8, v10, v11}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5330
    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v10

    .line 5331
    invoke-static {v10}, Lcom/android/camera/photos/PhotosUtils;->getSpecialTypeDescription(I)Ljava/lang/String;

    move-result-object v10

    .line 5332
    sget v11, Lcom/android/camera/exif/ExifInterface;->TAG_IMAGE_DESCRIPTION:I

    invoke-virtual {v8, v11, v10}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5333
    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10}, Lcom/android/camera/CaptureModule;->access$10300(Lcom/android/camera/CaptureModule;)I

    move-result v10

    if-eqz v10, :cond_c

    .line 5334
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2, v0}, Lcom/android/camera/CaptureModule;->access$10802(Lcom/android/camera/CaptureModule;[B)[B

    .line 5335
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$10900(Lcom/android/camera/CaptureModule;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 5336
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$8100(Lcom/android/camera/CaptureModule;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 5337
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 5339
    :cond_a
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2, v0, v9}, Lcom/android/camera/CaptureModule;->showCapturedReview([BI)V

    goto/16 :goto_6

    .line 5341
    :cond_b
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->onCaptureDone()V

    goto/16 :goto_6

    .line 5345
    :cond_c
    :try_start_1
    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10}, Lcom/android/camera/CaptureModule;->access$1200(Lcom/android/camera/CaptureModule;)Landroid/location/Location;

    move-result-object v10

    if-nez v10, :cond_d

    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v10

    const-string v11, "jpeg"

    invoke-virtual {v10, v7, v11}, Lcom/android/camera/CameraActivity;->addNoneLocationPath(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-lez v4, :cond_f

    const-string v10, "_"

    .line 5347
    invoke-virtual {v7, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    array-length v10, v10

    const/4 v11, 0x3

    if-ne v10, v11, :cond_e

    .line 5348
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_COVER"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 5350
    :cond_e
    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10, v7}, Lcom/android/camera/CaptureModule;->access$11000(Lcom/android/camera/CaptureModule;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 5352
    :cond_f
    iget-object v10, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v10}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v10

    const/16 v11, 0xc

    if-ne v10, v11, :cond_10

    .line 5353
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_PORTRAIT"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_10
    move-object v12, v7

    if-nez v4, :cond_11

    .line 5355
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v4

    if-nez v4, :cond_11

    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$800(Lcom/android/camera/CaptureModule;)I

    move-result v4

    if-eqz v4, :cond_11

    const-string v4, "CAM_CaptureModule"

    const-string v7, "play KEY home in the Shotting Process,not save another picture"

    .line 5356
    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 5358
    :cond_11
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v10

    const/4 v15, 0x0

    .line 5359
    invoke-virtual {v3}, Landroid/media/Image;->getWidth()I

    move-result v16

    invoke-virtual {v3}, Landroid/media/Image;->getHeight()I

    move-result v17

    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    .line 5360
    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$5900(Lcom/android/camera/CaptureModule;)Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v20

    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$6000(Lcom/android/camera/CaptureModule;)Landroid/content/ContentResolver;

    move-result-object v21

    const-string v22, "jpeg"

    move-object v11, v0

    move/from16 v18, v9

    move-object/from16 v19, v8

    .line 5358
    invoke-virtual/range {v10 .. v22}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 5361
    invoke-static {v6}, Lcom/android/camera/util/CameraUtil;->setThumbPreLoadPic(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    :goto_4
    const-string v4, "CAM_CaptureModule"

    .line 5369
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isFlashOff = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v8}, Lcom/android/camera/CaptureModule;->isFlashOff()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5370
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$700(Lcom/android/camera/CaptureModule;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 5371
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2, v0}, Lcom/android/camera/CaptureModule;->access$302(Lcom/android/camera/CaptureModule;[B)[B

    goto :goto_6

    .line 5372
    :cond_12
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v4}, Lcom/android/camera/CaptureModule;->getLongShotStop()Z

    move-result v4

    if-eqz v4, :cond_13

    .line 5373
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2, v5}, Lcom/android/camera/CaptureModule;->access$10402(Lcom/android/camera/CaptureModule;Z)Z

    goto :goto_6

    .line 5374
    :cond_13
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_16

    .line 5375
    iget-object v4, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$8300(Lcom/android/camera/CaptureModule;)Z

    move-result v4

    if-nez v4, :cond_15

    .line 5377
    invoke-static {}, Lcom/android/camera/CaptureModule;->access$7700()Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 5378
    :try_start_2
    iget-object v5, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v5

    iget-object v7, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v7}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7, v2}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;Z)V

    .line 5379
    iget-object v5, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5, v2}, Lcom/android/camera/CaptureModule;->access$8302(Lcom/android/camera/CaptureModule;Z)Z

    .line 5380
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_14

    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_14

    .line 5381
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 5382
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2, v6}, Lcom/android/camera/CaptureModule;->access$7802(Lcom/android/camera/CaptureModule;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 5384
    :cond_14
    monitor-exit v4

    goto :goto_5

    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 5387
    :cond_15
    :goto_5
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$8100(Lcom/android/camera/CaptureModule;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 5388
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 5393
    :cond_16
    :goto_6
    :try_start_3
    invoke-virtual {v3}, Landroid/media/Image;->close()V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1

    .line 5394
    iget-object v2, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/android/camera/IModuleProxy;->onPictureTaken([B)V

    .line 5395
    iget-object v0, v1, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    :catch_1
    return-void

    :catch_2
    move-exception v0

    .line 5364
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 5365
    :try_start_4
    invoke-virtual {v3}, Landroid/media/Image;->close()V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    return-void

    .line 5292
    :cond_17
    :goto_7
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    return-void
.end method
