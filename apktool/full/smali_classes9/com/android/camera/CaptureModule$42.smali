.class Lcom/android/camera/CaptureModule$42;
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

    .line 4486
    iput-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureBufferLost(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V
    .locals 0

    .line 4573
    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 4574
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onCaptureBufferLost frame num = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " mAppLongShotGet = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p3}, Lcom/android/camera/CaptureModule;->access$9300(Lcom/android/camera/CaptureModule;)I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " requestTag = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CAM_CaptureModule"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4575
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isQualcommPlatform()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "capture"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4576
    iget-object p0, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$9308(Lcom/android/camera/CaptureModule;)I

    :cond_0
    return-void
.end method

.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForLongshot onCaptureCompleted"

    .line 4535
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4536
    iget-object p0, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, p3}, Lcom/android/camera/CaptureModule;->access$9102(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureStillPictureForLongshot onCaptureFailed"

    .line 4543
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForLongshot onCaptureSequenceCompleted"

    .line 4549
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4550
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    const/4 p3, 0x0

    .line 4551
    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$702(Lcom/android/camera/CaptureModule;Z)Z

    .line 4552
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->backLastFlashModeForLongshot()V

    .line 4554
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p3, -0x2

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    .line 4555
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p2}, Lcom/android/camera/CaptureModule;->access$9202(Lcom/android/camera/CaptureModule;I)I

    .line 4556
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 4559
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->hideLongShotToast()V

    .line 4561
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0x8

    if-ne p1, p2, :cond_0

    .line 4562
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureModule$42$1;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureModule$42$1;-><init>(Lcom/android/camera/CaptureModule$42;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 7

    .line 4491
    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "preview"

    .line 4492
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 4496
    :cond_0
    iget-object p2, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$8600(Lcom/android/camera/CaptureModule;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "capture"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 4500
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p2, "CAM_CaptureModule"

    if-nez p1, :cond_2

    const-string p0, "onCaptureStarted on Pause"

    .line 4501
    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4504
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string p5, "pref_camera2_shutter_sound_key"

    invoke-virtual {p1, p5}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 4506
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "onCaptureStarted  KEY_SHUTTER_SOUND value = "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p6, "; mSoundPool = "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p6, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p6}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object p6

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p6, "; mIsRecordingVideo = "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p6, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p6}, Lcom/android/camera/CaptureModule;->access$1500(Lcom/android/camera/CaptureModule;)Z

    move-result p6

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p2, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4508
    iget-object p5, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p5}, Lcom/android/camera/CaptureModule;->access$700(Lcom/android/camera/CaptureModule;)Z

    move-result p5

    const/4 p6, 0x0

    if-eqz p5, :cond_4

    .line 4509
    iget-object p5, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p5}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p5

    invoke-virtual {p5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 4510
    iget-object p5, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p5, p3, p4}, Lcom/android/camera/CaptureModule;->access$8902(Lcom/android/camera/CaptureModule;J)J

    .line 4512
    iget-object p3, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Lcom/android/camera/CaptureModule;->setIsPlayShutterSoundBefore(Z)V

    if-eqz p1, :cond_3

    const-string p3, "on"

    .line 4513
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1500(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 4514
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8700(Lcom/android/camera/CaptureModule;)Landroid/media/SoundPool;

    move-result-object v0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9000(Lcom/android/camera/CaptureModule;)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    .line 4516
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object p3, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p3}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/camera/CaptureUI;->showLongShotToast(I)V

    .line 4517
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, p6}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 4519
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    instance-of p1, p1, Lcom/android/camera/ManualPhotoModuleProxy;

    if-eqz p1, :cond_4

    .line 4520
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ManualPhotoModuleProxy;

    invoke-virtual {p1, p6}, Lcom/android/camera/ManualPhotoModuleProxy;->setFullLayoutVisibility(Z)V

    .line 4525
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "captureStillPictureForLongshot onCaptureStarted: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p3}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4526
    iget-object p1, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8800(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    const/16 p2, 0x14

    if-lt p1, p2, :cond_5

    .line 4527
    iget-object p0, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, p6}, Lcom/android/camera/CaptureModule;->access$702(Lcom/android/camera/CaptureModule;Z)Z

    :cond_5
    return-void
.end method
