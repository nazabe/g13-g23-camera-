.class Lcom/android/camera/CaptureModule$10;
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

    .line 1519
    iput-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method

.method private processCaptureResult(Landroid/hardware/camera2/CaptureResult;)V
    .locals 1

    .line 1528
    iget-object v0, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$2002(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    .line 1529
    iget-object p0, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, p1}, Lcom/android/camera/CaptureModule;->access$2100(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 9

    .line 1549
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->isSettingPopupShow()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 1553
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->isShutterButtonProgressVisible()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isNotNeedVideoRecordingFocus()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1554
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->isNeedShowFocusBox()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1555
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$2200(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    .line 1558
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 1562
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$2300(Lcom/android/camera/CaptureModule;)V

    .line 1563
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$2400(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)Z

    .line 1564
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_3

    .line 1565
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, p3}, Lcom/android/camera/CaptureModule;->updateManualModuleResult(Landroid/hardware/camera2/CaptureResult;)V

    .line 1566
    :cond_3
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/hardware/camera2/params/Face;

    .line 1568
    iget-object v1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_scene_recognition_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1569
    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_auto_hdr_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1572
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05008a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    const-string v4, "enable"

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    const/4 v3, 0x1

    if-eqz p1, :cond_4

    .line 1573
    array-length v6, p1

    if-le v6, v3, :cond_4

    .line 1574
    array-length v6, p1

    sub-int/2addr v6, v3

    new-array v6, v6, [Landroid/hardware/camera2/params/Face;

    move v7, v5

    .line 1575
    :goto_0
    array-length v8, p1

    sub-int/2addr v8, v3

    if-ge v7, v8, :cond_5

    .line 1576
    aget-object v8, p1, v7

    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_4
    new-array v6, v5, [Landroid/hardware/camera2/params/Face;

    .line 1581
    :cond_5
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    array-length v7, p1

    if-lez v7, :cond_6

    array-length v7, p1

    sub-int/2addr v7, v3

    aget-object p1, p1, v7

    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result p1

    sub-int/2addr p1, v3

    if-ne p1, v3, :cond_6

    .line 1582
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v3, p1, Lcom/android/camera/CaptureModule;->mAutoHdrEnable:Z

    goto :goto_1

    .line 1584
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v5, p1, Lcom/android/camera/CaptureModule;->mAutoHdrEnable:Z

    :goto_1
    move-object p1, v6

    :cond_7
    if-eqz p1, :cond_8

    .line 1589
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$2500(Lcom/android/camera/CaptureModule;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1590
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    array-length v6, p1

    invoke-static {v3, p3, v6}, Lcom/android/camera/CaptureModule;->access$2600(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;I)[Lcom/android/camera/ExtendedFace;

    move-result-object v6

    invoke-static {v3, p1, v6}, Lcom/android/camera/CaptureModule;->access$2700(Lcom/android/camera/CaptureModule;[Landroid/hardware/camera2/params/Face;[Lcom/android/camera/ExtendedFace;)V

    goto :goto_2

    .line 1592
    :cond_8
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v6, 0x0

    invoke-static {v3, p1, v6}, Lcom/android/camera/CaptureModule;->access$2700(Lcom/android/camera/CaptureModule;[Landroid/hardware/camera2/params/Face;[Lcom/android/camera/ExtendedFace;)V

    .line 1593
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isSupportAutoSettingBeautyAttr()Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1594
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-nez p1, :cond_9

    sget-boolean p1, Lcom/android/camera/AutoPhotoModuleProxy;->isAutoSettingBeautyWhite:Z

    if-eqz p1, :cond_9

    .line 1596
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$2800(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    .line 1599
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f05000e

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1600
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1601
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 v3, 0x2

    if-ne p1, v3, :cond_b

    .line 1602
    :cond_a
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 1603
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$2900(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    goto :goto_3

    .line 1605
    :cond_b
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v5, p1, Lcom/android/camera/CaptureModule;->mAutoHdrEnable:Z

    .line 1610
    :goto_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v2

    const-string v3, "pref_camera2_flashmode_key"

    invoke-virtual {p1, v3, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 1611
    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v3}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v3

    const-string v4, "pref_camera2_video_flashmode_key"

    invoke-virtual {v2, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 1613
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v4, 0x9

    const-string v5, "auto"

    if-eqz v3, :cond_c

    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1614
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-eq v3, v0, :cond_c

    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1615
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    if-ne v3, v4, :cond_d

    .line 1616
    :cond_c
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    :cond_d
    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1617
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x1e

    if-eq v3, v6, :cond_e

    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1618
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x1f

    if-eq v3, v6, :cond_e

    iget-object v3, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1619
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v3

    const/16 v6, 0x22

    if-ne v3, v6, :cond_10

    .line 1620
    :cond_e
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    :cond_f
    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1621
    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$3000(Lcom/android/camera/CaptureModule;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1622
    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2, p3}, Lcom/android/camera/CaptureModule;->access$3100(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    .line 1624
    :cond_10
    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v3, 0xe

    if-eqz v2, :cond_11

    iget-object v2, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1625
    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v0, :cond_11

    iget-object v0, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1626
    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eq v0, v4, :cond_11

    iget-object v0, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1627
    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-ne v0, v3, :cond_12

    .line 1628
    :cond_11
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_12

    .line 1629
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p2, p3}, Lcom/android/camera/CaptureModule;->access$3200(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 1631
    :cond_12
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0xc

    if-ne p1, p2, :cond_13

    .line 1632
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$3300(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureResult;)V

    .line 1635
    :cond_13
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1636
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ne p1, v3, :cond_15

    :cond_14
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    .line 1637
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/SettingsManager;->getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportPicauto()Z

    move-result p1

    if-eqz p1, :cond_15

    const-string p1, "on"

    .line 1638
    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_4

    .line 1642
    :cond_15
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureModule$10$1;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureModule$10$1;-><init>(Lcom/android/camera/CaptureModule$10;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1648
    :goto_4
    invoke-direct {p0, p3}, Lcom/android/camera/CaptureModule$10;->processCaptureResult(Landroid/hardware/camera2/CaptureResult;)V

    .line 1649
    iget-object p1, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/imageprocessor/PostProcessor;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object p0, p0, Lcom/android/camera/CaptureModule$10;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$3400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/imageprocessor/PostProcessor;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/camera/imageprocessor/PostProcessor;->onMetaAvailable(Landroid/hardware/camera2/TotalCaptureResult;)V

    :cond_16
    return-void
.end method

.method public onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V
    .locals 0

    .line 0
    return-void
.end method
