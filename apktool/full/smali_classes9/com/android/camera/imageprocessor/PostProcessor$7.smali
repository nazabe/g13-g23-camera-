.class Lcom/android/camera/imageprocessor/PostProcessor$7;
.super Ljava/lang/Object;
.source "PostProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/imageprocessor/PostProcessor;->processImage(Ljava/lang/String;JLcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;

.field final synthetic val$contentResolver:Landroid/content/ContentResolver;

.field final synthetic val$date:J

.field final synthetic val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

.field final synthetic val$mediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;Ljava/lang/String;JLcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1042
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    iput-object p2, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iput-object p3, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$title:Ljava/lang/String;

    iput-wide p4, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$date:J

    iput-object p6, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$mediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    iput-object p7, p0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$contentResolver:Landroid/content/ContentResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    move-object/from16 v0, p0

    .line 1046
    iget-object v1, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1600(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1047
    :try_start_0
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$handler:Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;

    iget-boolean v2, v2, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->isRunning:Z

    if-nez v2, :cond_0

    .line 1048
    monitor-exit v1

    return-void

    .line 1050
    :cond_0
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;

    move-result-object v2

    .line 1051
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->isSelfieMirrorOn()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isBackCamera()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1053
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v3

    const/16 v6, 0xb4

    if-ne v3, v6, :cond_1

    goto :goto_0

    :cond_1
    move v12, v4

    goto :goto_1

    :cond_2
    :goto_0
    move v12, v5

    .line 1058
    :goto_1
    iget-object v7, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    iget-object v8, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->mData:[B

    iget v9, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->stride:I

    iget v10, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->height:I

    iget v3, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->width:I

    sub-int v11, v9, v3

    invoke-static/range {v7 .. v12}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2300(Lcom/android/camera/imageprocessor/PostProcessor;[BIIIZ)I

    .line 1062
    :cond_3
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2400(Lcom/android/camera/imageprocessor/PostProcessor;)V

    .line 1063
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    sget-object v6, Lcom/android/camera/imageprocessor/PostProcessor$STATUS;->INIT:Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    invoke-static {v3, v6}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2002(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/PostProcessor$STATUS;)Lcom/android/camera/imageprocessor/PostProcessor$STATUS;

    .line 1064
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2500(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 1065
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2500(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->stopMonitor()V

    .line 1067
    :cond_4
    iget-object v3, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v6

    iget-object v7, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {v7, v5}, Lcom/android/camera/imageprocessor/PostProcessor;->waitForMetaData(I)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v5

    invoke-virtual {v3, v2, v6, v5}, Lcom/android/camera/imageprocessor/PostProcessor;->nv21ToJpeg(Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;ILandroid/hardware/camera2/TotalCaptureResult;)[B

    move-result-object v3

    .line 1068
    iget-object v5, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v5}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v5

    invoke-interface {v5, v3}, Lcom/android/camera/IModuleProxy;->onPictureTaken([B)V

    .line 1069
    iget-object v5, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v5}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/camera/CaptureModule;->getCurrentIntentMode()I

    move-result v5

    if-ne v5, v4, :cond_6

    .line 1071
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/android/camera/CaptureModule;->setJpegImageData([B)V

    .line 1072
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isQuickCapture()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1073
    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->onCaptureDone()V

    goto :goto_2

    .line 1075
    :cond_5
    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v0

    invoke-virtual {v2, v3, v0}, Lcom/android/camera/CaptureModule;->showCapturedReview([BI)V

    .line 1077
    :goto_2
    monitor-exit v1

    return-void

    .line 1079
    :cond_6
    invoke-static {v3}, Lcom/android/camera/Exif;->getExif([B)Lcom/android/camera/exif/ExifInterface;

    move-result-object v16

    .line 1085
    iget-object v4, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v4}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2600(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getMediaSaveService()Lcom/android/camera/MediaSaveService;

    move-result-object v7

    iget-object v9, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$title:Ljava/lang/String;

    iget-wide v10, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$date:J

    const/4 v12, 0x0

    iget-object v4, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    .line 1086
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v13

    iget-object v2, v2, Lcom/android/camera/imageprocessor/filter/ImageFilter$ResultImage;->outRoi:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v14

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 1087
    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$2200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v15

    iget-object v2, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$mediaSavedListener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    iget-object v4, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->val$contentResolver:Landroid/content/ContentResolver;

    const-string v19, "jpeg"

    move-object v8, v3

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    .line 1085
    invoke-virtual/range {v7 .. v19}, Lcom/android/camera/MediaSaveService;->addImage([BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V

    .line 1088
    iget-object v0, v0, Lcom/android/camera/imageprocessor/PostProcessor$7;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/camera/CaptureModule;->updateThumbnailJpegData([B)V

    .line 1089
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
