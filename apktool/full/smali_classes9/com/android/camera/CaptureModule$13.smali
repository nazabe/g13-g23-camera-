.class Lcom/android/camera/CaptureModule$13;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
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

    .line 1683
    iput-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    .line 1790
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onClosed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_CaptureModule"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1792
    iget-object p0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$3900(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/Semaphore;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    return-void
.end method

.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    .line 1749
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 1750
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDisconnected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_CaptureModule"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1751
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 2

    .line 1756
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1757
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onError "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_CaptureModule"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1758
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3800(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3600(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1759
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3600(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 1760
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3602(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 1762
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, -0x5

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    .line 1763
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3900(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/Semaphore;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1764
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3802(Lcom/android/camera/CaptureModule;Z)Z

    .line 1765
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->stopRecordingVideoAndSwitchPic()V

    :cond_1
    const/4 p1, 0x4

    if-eq p2, p1, :cond_4

    const/4 p1, 0x3

    if-eq p2, p1, :cond_4

    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    goto :goto_0

    .line 1781
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1784
    iget-object p0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_3
    return-void

    .line 1769
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureModule$13$2;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureModule$13$2;-><init>(Lcom/android/camera/CaptureModule$13;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 6

    .line 1687
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraEndTime:J

    .line 1688
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraEndTime:J

    iget-object v2, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v2, Lcom/android/camera/CameraActivity;->mOpenCameraStartTime:J

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/android/camera/CameraActivity;->mOpenCameraRunTime:J

    .line 1689
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v0, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-string v0, "CAM_CaptureModule"

    .line 1690
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[launching time] openCamera - , runtime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v2, Lcom/android/camera/CameraActivity;->mOpenCameraRunTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1691
    :cond_0
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1692
    iget-object v1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/camera/Util;->setGlobalContext(Landroid/content/Context;)V

    const-string v1, "CAM_CaptureModule"

    .line 1693
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onOpened "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1694
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    .line 1696
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$3602(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 1697
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3702(Lcom/android/camera/CaptureModule;Z)Z

    .line 1698
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3802(Lcom/android/camera/CaptureModule;Z)Z

    .line 1699
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3900(Lcom/android/camera/CaptureModule;)Ljava/util/concurrent/Semaphore;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1700
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1701
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->closeCamera()V

    .line 1704
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4100(Lcom/android/camera/CaptureModule;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    const-string v0, "CAM_CaptureModule"

    const-string v1, "waitDoneLock notifyAll"

    .line 1705
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1706
    iget-object p0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$4100(Lcom/android/camera/CaptureModule;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1707
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 1711
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    move v1, v0

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    invoke-static {p1, v1}, Lcom/android/camera/CaptureModule;->access$4202(Lcom/android/camera/CaptureModule;Z)Z

    .line 1713
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p1

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 1714
    iget-object v1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1, v3}, Lcom/android/camera/CaptureModule;->access$4402(Lcom/android/camera/CaptureModule;Z)Z

    move v1, v3

    .line 1715
    :goto_1
    array-length v4, p1

    if-ge v1, v4, :cond_5

    .line 1716
    aget v4, p1, v1

    const/4 v5, 0x4

    if-eq v4, v5, :cond_3

    const/4 v5, 0x7

    if-ne v4, v5, :cond_4

    .line 1718
    :cond_3
    iget-object v4, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4, v0}, Lcom/android/camera/CaptureModule;->access$4402(Lcom/android/camera/CaptureModule;Z)Z

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    const-string p1, "CAM_CaptureModule"

    .line 1721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mLegacyDevice = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$4200(Lcom/android/camera/CaptureModule;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mReprocessZslEnable = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$4400(Lcom/android/camera/CaptureModule;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1723
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v2, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4500(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1725
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CaptureModule$13$1;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureModule$13$1;-><init>(Lcom/android/camera/CaptureModule$13;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1732
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v3}, Lcom/android/camera/CaptureModule;->access$4502(Lcom/android/camera/CaptureModule;Z)Z

    .line 1734
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4700(Lcom/android/camera/CaptureModule;)V

    .line 1740
    iget-object p1, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4100(Lcom/android/camera/CaptureModule;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_1
    const-string v0, "CAM_CaptureModule"

    const-string v1, "waitDoneLock notifyAll"

    .line 1741
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1742
    iget-object p0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$4100(Lcom/android/camera/CaptureModule;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1743
    monitor-exit p1

    return-void

    :catchall_1
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0
.end method
