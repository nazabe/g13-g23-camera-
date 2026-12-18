.class Lcom/android/camera/imageprocessor/PostProcessor$8$1;
.super Ljava/lang/Object;
.source "PostProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/imageprocessor/PostProcessor$8;->onImageAvailable(Landroid/media/ImageReader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

.field final synthetic val$image:Landroid/media/Image;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor$8;Landroid/media/Image;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1137
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    .line 1139
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1140
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v3, v3, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2800(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 1141
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2800(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1142
    :cond_0
    iget-object v2, v1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    :goto_0
    move-object v5, v2

    if-nez v1, :cond_1

    const-wide/16 v1, -0x1

    goto :goto_1

    .line 1143
    :cond_1
    iget-wide v1, v1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->date:J

    :goto_1
    move-wide v6, v1

    .line 1144
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1145
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 1146
    new-array v15, v1, [B

    .line 1147
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v15, v2, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 1148
    invoke-static {v15}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v1

    .line 1149
    invoke-static {v1}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v11

    .line 1150
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCurrentIntentMode()I

    move-result v1

    if-eqz v1, :cond_3

    .line 1151
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1, v15}, Lcom/android/camera/CaptureModule;->setJpegImageData([B)V

    .line 1152
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isQuickCapture()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1153
    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onCaptureDone()V

    goto/16 :goto_3

    .line 1155
    :cond_2
    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v15, v11}, Lcom/android/camera/CaptureModule;->showCapturedReview([BI)V

    goto/16 :goto_3

    .line 1158
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->getSavePictureFormat()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 1160
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_jpegquality_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1162
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->getQualityNumber(Ljava/lang/String;)I

    move-result v1

    .line 1163
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v2, v2, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v3

    const/4 v8, 0x0

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    .line 1164
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    move-result v9

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v2}, Landroid/media/Image;->getHeight()I

    move-result v10

    const/4 v12, 0x0

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v2, v2, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v2, v2, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 1165
    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getMediaSavedListener()Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v14

    const-string v16, "heif"

    move-object v4, v15

    move-object v2, v15

    move v15, v1

    .line 1163
    invoke-virtual/range {v3 .. v16}, Lcom/android/camera/MediaSaveService;->addHEIFImageFromJpeg([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;ILjava/lang/String;)V

    goto :goto_2

    :cond_4
    move-object v2, v15

    .line 1167
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v3

    const/4 v8, 0x0

    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    .line 1168
    invoke-virtual {v1}, Landroid/media/Image;->getCropRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v9

    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->getCropRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v10

    const/4 v12, 0x0

    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 1169
    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getMediaSavedListener()Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    move-result-object v13

    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    const-string v15, "jpeg"

    move-object v4, v2

    .line 1167
    invoke-virtual/range {v3 .. v15}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 1171
    :goto_2
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->this$1:Lcom/android/camera/imageprocessor/PostProcessor$8;

    iget-object v1, v1, Lcom/android/camera/imageprocessor/PostProcessor$8;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/camera/CaptureModule;->updateThumbnailJpegData([B)V

    .line 1172
    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$8$1;->val$image:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    :goto_3
    return-void
.end method
