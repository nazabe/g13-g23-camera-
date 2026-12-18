.class Lcom/android/camera/CaptureModule$41;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CaptureModule.java"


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

    .line 4396
    iput-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureBufferLost(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V
    .locals 0

    .line 4477
    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 4478
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " com onCaptureBufferLost frame num = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " requestTag = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_CaptureModule"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4479
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    iget-boolean p2, p2, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz p2, :cond_0

    const-string p2, "capture"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4482
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method

.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForCommon onCaptureCompleted"

    .line 4412
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4413
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p3, p0, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    .line 4422
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 4423
    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$8302(Lcom/android/camera/CaptureModule;Z)Z

    .line 4424
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$8102(Lcom/android/camera/CaptureModule;Z)Z

    .line 4425
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$8402(Lcom/android/camera/CaptureModule;Z)Z

    .line 4426
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->hideThumbnailPreviewAnimation()V

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForCommon onCaptureFailed"

    .line 4427
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4428
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 1

    const-string p1, "captureStillPictureForCommon onCaptureSequenceCompleted"

    const-string p2, "CAM_CaptureModule"

    .line 4434
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4436
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p3, 0x1

    iput-boolean p3, p1, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    .line 4437
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    const/4 p3, 0x7

    invoke-virtual {p1, p3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4438
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/os/Handler;->removeMessages(I)V

    .line 4439
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    .line 4440
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 4442
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object p3, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    iget-object p3, p3, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 4443
    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p3

    iget-object p4, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p4}, Lcom/android/camera/CaptureModule;->access$7200(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object p4

    iget-object v0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v0

    .line 4442
    invoke-virtual {p1, p3, p4, v0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4449
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 4447
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 4445
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 4451
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p3, Lcom/android/camera/CaptureModule$41$1;

    invoke-direct {p3, p0}, Lcom/android/camera/CaptureModule$41$1;-><init>(Lcom/android/camera/CaptureModule$41;)V

    invoke-virtual {p1, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4459
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    .line 4460
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "capture delayTime = "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4461
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureModule$41$2;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureModule$41$2;-><init>(Lcom/android/camera/CaptureModule$41;)V

    int-to-long p3, p3

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4472
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForCommon onCaptureStarted"

    .line 4401
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4402
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8200(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 4403
    iget-object p1, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 4405
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method
