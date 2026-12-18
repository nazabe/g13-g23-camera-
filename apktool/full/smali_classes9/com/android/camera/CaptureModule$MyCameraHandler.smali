.class Lcom/android/camera/CaptureModule$MyCameraHandler;
.super Landroid/os/Handler;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyCameraHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;Landroid/os/Looper;)V
    .locals 0

    .line 11564
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    .line 11565
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    .line 11570
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 11571
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    const-string v1, "CAM_CaptureModule"

    const/16 v2, 0x9

    if-eqz p1, :cond_b

    const/4 v3, 0x1

    if-eq p1, v3, :cond_a

    if-eq p1, v0, :cond_7

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x7

    if-eq p1, v0, :cond_4

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    if-eq p1, v2, :cond_1

    const/16 v0, 0x16

    if-eq p1, v0, :cond_0

    goto/16 :goto_2

    .line 11609
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 11610
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$14700(Lcom/android/camera/CaptureModule;)V

    goto/16 :goto_2

    .line 11644
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v3}, Lcom/android/camera/CaptureModule;->access$15102(Lcom/android/camera/CaptureModule;Z)Z

    goto/16 :goto_2

    .line 11653
    :cond_2
    invoke-static {}, Lcom/android/camera/Storage;->getAvailableSpace()J

    move-result-wide v4

    const-wide/32 v6, 0xc800000

    cmp-long p1, v4, v6

    if-gtz p1, :cond_3

    .line 11655
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1500(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 11656
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->stopRecordingVideoAndSwitchPic()V

    .line 11657
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    .line 11658
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 11659
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    const-string p0, "storage space is low"

    .line 11660
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 11663
    :cond_3
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p0

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_2

    .line 11641
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    if-eqz p1, :cond_11

    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    goto/16 :goto_2

    .line 11573
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3600(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 11574
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3600(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 11575
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3602(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 11577
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7600(Lcom/android/camera/CaptureModule;)Landroid/media/ImageReader;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 11578
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7600(Lcom/android/camera/CaptureModule;)Landroid/media/ImageReader;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V

    .line 11579
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule;->access$7602(Lcom/android/camera/CaptureModule;Landroid/media/ImageReader;)Landroid/media/ImageReader;

    goto/16 :goto_2

    .line 11616
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->getTimeCameraId(I)I

    move-result p1

    .line 11617
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_timer_key"

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0"

    .line 11618
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$3500(Lcom/android/camera/CaptureModule;)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_8

    .line 11619
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureModule$MyCameraHandler$1;

    invoke-direct {v1, p0, p1}, Lcom/android/camera/CaptureModule$MyCameraHandler$1;-><init>(Lcom/android/camera/CaptureModule$MyCameraHandler;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_2

    .line 11628
    :cond_8
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$14902(Lcom/android/camera/CaptureModule;Z)Z

    .line 11629
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 11630
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    .line 11631
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 11632
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 11633
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v3, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 11634
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$15000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->updateThumbnailAndPlayShutterSound()V

    .line 11635
    :cond_9
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$15002(Lcom/android/camera/CaptureModule;Z)Z

    .line 11636
    iget-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v3}, Lcom/android/camera/CaptureModule;->access$14902(Lcom/android/camera/CaptureModule;Z)Z

    .line 11637
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureStillPicture()V

    goto/16 :goto_2

    .line 11613
    :cond_a
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$14800(Lcom/android/camera/CaptureModule;)V

    goto/16 :goto_2

    .line 11583
    :cond_b
    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ActivitysManager;->getActivitys()Ljava/util/List;

    move-result-object p1

    .line 11584
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OPEN_CAMERA activitys .size"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mActivity = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11585
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v0, :cond_10

    .line 11586
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const-string v3, " index + "

    if-ne v0, v2, :cond_d

    .line 11587
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 11588
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OPEN_CAMERA list 1 activity "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/android/camera/ActivitysManager;->getIndex(Landroid/app/Activity;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11589
    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/camera/ActivitysManager;->getIndex(Landroid/app/Activity;)I

    move-result v4

    if-eq v4, v2, :cond_c

    .line 11590
    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->clearScreenLight()V

    .line 11591
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    goto :goto_0

    .line 11595
    :cond_d
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 11596
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OPEN_CAMERA list 2 activity "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/android/camera/ActivitysManager;->getIndex(Landroid/app/Activity;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 11597
    invoke-static {}, Lcom/android/camera/ActivitysManager;->getInstance()Lcom/android/camera/ActivitysManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/camera/ActivitysManager;->getIndex(Landroid/app/Activity;)I

    move-result v4

    if-ne v4, v2, :cond_e

    .line 11598
    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->clearScreenLight()V

    .line 11599
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    goto :goto_1

    .line 11603
    :cond_f
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$14700(Lcom/android/camera/CaptureModule;)V

    goto :goto_2

    .line 11605
    :cond_10
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$14700(Lcom/android/camera/CaptureModule;)V

    :cond_11
    :goto_2
    return-void
.end method
