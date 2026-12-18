.class Lcom/android/camera/CaptureModule$25;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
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

    .line 2404
    iput-object p1, p0, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "onRawImageAvailable +"

    const-string v2, "CAM_CaptureModule"

    .line 2408
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2413
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2414
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    new-instance v3, Lcom/android/camera/CaptureModule$NamedImages;

    invoke-direct {v3}, Lcom/android/camera/CaptureModule$NamedImages;-><init>()V

    invoke-static {v0, v3}, Lcom/android/camera/CaptureModule;->access$5802(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$NamedImages;)Lcom/android/camera/CaptureModule$NamedImages;

    .line 2416
    :cond_0
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v0

    iget-object v3, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    iget-wide v3, v3, Lcom/android/camera/CaptureModule;->mCaptureStartTime:J

    invoke-virtual {v0, v3, v4}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 2417
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v7, 0x0

    goto :goto_0

    .line 2418
    :cond_1
    iget-object v4, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    move-object v7, v4

    :goto_0
    if-nez v0, :cond_2

    const-wide/16 v4, -0x1

    goto :goto_1

    .line 2419
    :cond_2
    iget-wide v4, v0, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v8, v4

    .line 2420
    invoke-virtual/range {p1 .. p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v4

    if-nez v4, :cond_3

    const-string v0, "ImageReader#acquireNextImage() is null."

    .line 2422
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2425
    :catch_0
    :cond_3
    :goto_2
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    iget-object v0, v0, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    if-nez v0, :cond_4

    const-wide/16 v5, 0x5

    .line 2426
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 2428
    :cond_4
    new-instance v0, Landroid/hardware/camera2/DngCreator;

    iget-object v5, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5}, Lcom/android/camera/CaptureModule;->access$4300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    iget-object v6, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    iget-object v6, v6, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    invoke-direct {v0, v5, v6}, Landroid/hardware/camera2/DngCreator;-><init>(Landroid/hardware/camera2/CameraCharacteristics;Landroid/hardware/camera2/CaptureResult;)V

    .line 2429
    iget-object v5, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->getRawOrientation()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/hardware/camera2/DngCreator;->setOrientation(I)Landroid/hardware/camera2/DngCreator;

    .line 2430
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getRawOrientation() = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v6}, Lcom/android/camera/CaptureModule;->getRawOrientation()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2434
    :try_start_1
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v15}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_2

    .line 2436
    :try_start_2
    invoke-virtual {v0, v15, v4}, Landroid/hardware/camera2/DngCreator;->writeImage(Ljava/io/OutputStream;Landroid/media/Image;)V

    .line 2437
    invoke-virtual {v15}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v6, v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 2439
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 2440
    invoke-virtual {v15}, Ljava/io/ByteArrayOutputStream;->close()V

    const/4 v6, 0x0

    .line 2442
    :goto_3
    invoke-static {v6}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v0

    .line 2443
    invoke-static {v0}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v13

    .line 2448
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v5

    const/4 v10, 0x0

    .line 2449
    invoke-virtual {v4}, Landroid/media/Image;->getWidth()I

    move-result v11

    invoke-virtual {v4}, Landroid/media/Image;->getHeight()I

    move-result v12

    const/4 v14, 0x0

    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    .line 2450
    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$5900(Lcom/android/camera/CaptureModule;)Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v0

    iget-object v3, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$6000(Lcom/android/camera/CaptureModule;)Landroid/content/ContentResolver;

    move-result-object v16

    const-string v17, "dng"

    move-object v3, v15

    move-object v15, v0

    .line 2448
    invoke-virtual/range {v5 .. v17}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 2451
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 2452
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 2459
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 2460
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    const-string v1, "NullPointException"

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$6100(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    goto :goto_4

    :catch_3
    move-exception v0

    .line 2456
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 2457
    iget-object v0, v1, Lcom/android/camera/CaptureModule$25;->this$0:Lcom/android/camera/CaptureModule;

    const-string v1, "IllegalStateException"

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$6100(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    goto :goto_4

    :catch_4
    move-exception v0

    .line 2454
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2462
    :goto_4
    invoke-virtual {v4}, Landroid/media/Image;->close()V

    const-string v0, "onRawImageAvailable -"

    .line 2469
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
