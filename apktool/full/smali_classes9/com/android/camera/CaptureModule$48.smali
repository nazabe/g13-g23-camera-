.class Lcom/android/camera/CaptureModule$48;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->createVideoSnapshotImageReader()V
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

    .line 5481
    iput-object p1, p0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 18

    move-object/from16 v0, p0

    .line 5484
    invoke-virtual/range {p1 .. p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v1

    .line 5485
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v2

    if-nez v2, :cond_0

    .line 5486
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    new-instance v3, Lcom/android/camera/CaptureModule$NamedImages;

    invoke-direct {v3}, Lcom/android/camera/CaptureModule$NamedImages;-><init>()V

    invoke-static {v2, v3}, Lcom/android/camera/CaptureModule;->access$5802(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$NamedImages;)Lcom/android/camera/CaptureModule$NamedImages;

    .line 5488
    :cond_0
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v2

    iget-object v3, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    iget-wide v3, v3, Lcom/android/camera/CaptureModule;->mCaptureStartTime:J

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 5489
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    .line 5490
    :cond_1
    iget-object v3, v2, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    :goto_0
    move-object v6, v3

    if-nez v2, :cond_2

    const-wide/16 v2, -0x1

    goto :goto_1

    .line 5491
    :cond_2
    iget-wide v2, v2, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v7, v2

    .line 5493
    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 5494
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    new-array v15, v4, [B

    .line 5495
    invoke-virtual {v2, v15}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 5497
    invoke-static {v15}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v13

    .line 5498
    invoke-static {v13}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v12

    .line 5499
    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_SOFTWARE:I

    const-string v4, " "

    invoke-virtual {v13, v2, v4}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5500
    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_ARTIST:I

    invoke-virtual {v13, v2, v4}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5501
    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_COPYRIGHT:I

    invoke-virtual {v13, v2, v4}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5502
    sget v2, Lcom/android/camera/exif/ExifInterface;->TAG_IMAGE_DESCRIPTION:I

    invoke-virtual {v13, v2, v4}, Lcom/android/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/android/camera/exif/ExifTag;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/android/camera/exif/ExifInterface;->setTag(Lcom/android/camera/exif/ExifTag;)Lcom/android/camera/exif/ExifTag;

    .line 5504
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v4

    const/4 v9, 0x0

    .line 5505
    invoke-virtual {v1}, Landroid/media/Image;->getWidth()I

    move-result v10

    invoke-virtual {v1}, Landroid/media/Image;->getHeight()I

    move-result v11

    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    .line 5506
    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$5900(Lcom/android/camera/CaptureModule;)Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v14

    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$6000(Lcom/android/camera/CaptureModule;)Landroid/content/ContentResolver;

    move-result-object v2

    const-string v16, "jpeg"

    move-object v5, v15

    move-object/from16 v17, v15

    move-object v15, v2

    .line 5504
    invoke-virtual/range {v4 .. v16}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 5507
    iget-object v2, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    move-object/from16 v4, v17

    invoke-virtual {v2, v4, v3}, Lcom/android/camera/CameraActivity;->updateThumbnail([BZ)V

    .line 5508
    invoke-virtual {v1}, Landroid/media/Image;->close()V

    .line 5509
    iget-object v0, v0, Lcom/android/camera/CaptureModule$48;->this$0:Lcom/android/camera/CaptureModule;

    iget-boolean v1, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz v1, :cond_3

    .line 5510
    iput-boolean v3, v0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 5512
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5513
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_quick_zoom_key"

    const-string v2, "on"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_3
    return-void
.end method
