.class Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;
.super Ljava/lang/Object;
.source "PostProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/PostProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ImageHandlerTask"
.end annotation


# instance fields
.field private mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

.field mMutureLock:Ljava/util/concurrent/Semaphore;

.field private mRawImageReader:Landroid/media/ImageReader;

.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;)V
    .locals 1

    .line 247
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 248
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    .line 249
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    .line 250
    new-instance p1, Ljava/util/concurrent/Semaphore;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 7

    const-string v0, "CAM_PostProcessor"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 255
    :try_start_0
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$000(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 256
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->isLongShotActive()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$200(Lcom/android/camera/imageprocessor/PostProcessor;)I

    move-result v3

    if-lez v3, :cond_2

    .line 257
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    .line 259
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    if-eqz v3, :cond_0

    .line 260
    invoke-virtual {v3}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    .line 262
    :goto_0
    new-instance v4, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    invoke-direct {v4}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;-><init>()V

    .line 263
    invoke-virtual {v4, p1, v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 264
    iget-object v5, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    const/4 v6, 0x1

    invoke-virtual {v5, v4, v6}, Lcom/android/camera/imageprocessor/PostProcessor;->onContinuousZSLImage(Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 265
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    if-eqz v3, :cond_1

    .line 267
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    :cond_1
    return-void

    .line 272
    :cond_2
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$400(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 273
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    .line 275
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    if-eqz v3, :cond_3

    .line 276
    invoke-virtual {v3}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v2

    .line 278
    :goto_1
    new-instance v4, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    invoke-direct {v4}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;-><init>()V

    .line 279
    invoke-virtual {v4, p1, v3}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->setImage(Landroid/media/Image;Landroid/media/Image;)V

    .line 280
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$500(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object p1

    if-nez p1, :cond_4

    .line 281
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v4}, Lcom/android/camera/imageprocessor/PostProcessor;->access$600(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;)V

    return-void

    .line 284
    :cond_4
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v4}, Lcom/android/camera/imageprocessor/PostProcessor;->access$600(Lcom/android/camera/imageprocessor/PostProcessor;Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;)V

    .line 285
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 286
    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$500(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v3

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 285
    invoke-static {p1, v3, v4}, Lcom/android/camera/imageprocessor/PostProcessor;->access$700(Lcom/android/camera/imageprocessor/PostProcessor;J)Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 287
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v3

    if-eqz v3, :cond_6

    const-string v3, "ZSL fall off image is found"

    .line 288
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getImage()Landroid/media/Image;

    move-result-object v4

    iget-object v5, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v5}, Lcom/android/camera/imageprocessor/PostProcessor;->access$500(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/android/camera/imageprocessor/PostProcessor;->access$800(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 290
    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/ZSLQueue$ImageItem;->getRawImage()Landroid/media/Image;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 292
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$900(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V

    .line 294
    :cond_5
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$402(Lcom/android/camera/imageprocessor/PostProcessor;Z)Z

    .line 295
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1000(Lcom/android/camera/imageprocessor/PostProcessor;)V

    .line 296
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$502(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    goto :goto_2

    .line 298
    :cond_6
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1000(Lcom/android/camera/imageprocessor/PostProcessor;)V

    :goto_2
    return-void

    .line 303
    :cond_7
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1

    .line 305
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    if-eqz v3, :cond_8

    .line 306
    invoke-virtual {v3}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v3

    goto :goto_3

    :cond_8
    move-object v3, v2

    :goto_3
    if-nez p1, :cond_9

    return-void

    .line 312
    :cond_9
    iget-object v4, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v4}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v4

    if-nez v4, :cond_b

    .line 313
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    if-eqz v3, :cond_a

    .line 315
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    :cond_a
    return-void

    .line 319
    :cond_b
    iget-object v4, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    if-eqz v4, :cond_e

    invoke-virtual {v4}, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->isTaken()Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_4

    .line 327
    :cond_c
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    if-eqz v3, :cond_d

    .line 329
    invoke-virtual {v3}, Landroid/media/Image;->close()V

    .line 331
    :cond_d
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    .line 320
    :cond_e
    :goto_4
    iget-object v4, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v4}, Lcom/android/camera/imageprocessor/PostProcessor;->access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v4

    if-eqz v4, :cond_f

    if-eqz v3, :cond_f

    .line 321
    new-instance v4, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    iget-object v5, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {v4, v5, p1, v3}, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;Landroid/media/Image;)V

    iput-object v4, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    goto :goto_5

    .line 323
    :cond_f
    new-instance v3, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    iget-object v4, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {v3, v4, p1}, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;-><init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V

    iput-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    .line 325
    :goto_5
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 334
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1100(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 335
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1100(Lcom/android/camera/imageprocessor/PostProcessor;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7

    :cond_10
    const-string v3, "onImageAvailable no zsl"

    .line 338
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 342
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1200(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V

    .line 343
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$300(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    if-eqz p1, :cond_11

    .line 344
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    goto :goto_6

    :cond_11
    move-object p1, v2

    :goto_6
    if-eqz p1, :cond_12

    .line 347
    iget-object v3, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v3, p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$900(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/media/Image;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :catch_0
    const-string p1, "Max images has been already acquired. "

    .line 352
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$402(Lcom/android/camera/imageprocessor/PostProcessor;Z)Z

    .line 354
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1, v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$502(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    .line 355
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1000(Lcom/android/camera/imageprocessor/PostProcessor;)V

    :cond_12
    :goto_7
    return-void
.end method

.method public run()V
    .locals 3

    .line 361
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->getImage()Landroid/media/Image;

    move-result-object v0

    .line 362
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mImageWrapper:Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;

    invoke-virtual {v1}, Lcom/android/camera/imageprocessor/PostProcessor$ImageWrapper;->getRawImage()Landroid/media/Image;

    move-result-object v1

    .line 364
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->acquire()V

    .line 365
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$000(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 366
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1300(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/ZSLQueue;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 367
    iget-object v2, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {v2}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1300(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/imageprocessor/ZSLQueue;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/android/camera/imageprocessor/ZSLQueue;->add(Landroid/media/Image;Landroid/media/Image;)V

    .line 370
    :cond_0
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mMutureLock:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setRawImageReader(Landroid/media/ImageReader;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ImageHandlerTask;->mRawImageReader:Landroid/media/ImageReader;

    return-void
.end method
