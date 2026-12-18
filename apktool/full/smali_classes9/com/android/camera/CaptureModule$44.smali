.class Lcom/android/camera/CaptureModule$44;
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

    .line 4610
    iput-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 10

    .line 4616
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/APSProcessorItem;->getMetasNum()I

    move-result p1

    const-string p2, "CAM_CaptureModule"

    if-nez p1, :cond_9

    .line 4617
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$9502(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    .line 4618
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/android/camera/APSProcessorItem;->setCaptureResult(Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 4620
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/hardware/camera2/params/Face;

    .line 4621
    array-length v0, p1

    const/4 v1, 0x0

    if-lez v0, :cond_3

    mul-int/lit8 v2, v0, 0x4

    .line 4624
    new-array v2, v2, [I

    .line 4625
    iget-object v3, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$9600(Lcom/android/camera/CaptureModule;)Landroid/util/Size;

    move-result-object v3

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$9700(Lcom/android/camera/CaptureModule;)Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 4626
    iget-object v4, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$9600(Lcom/android/camera/CaptureModule;)Landroid/util/Size;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5}, Lcom/android/camera/CaptureModule;->access$9700(Lcom/android/camera/CaptureModule;)Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    move v5, v1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 4628
    aget-object v6, p1, v1

    invoke-virtual {v6}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v6

    int-to-double v6, v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    cmpg-double v6, v6, v8

    if-ltz v6, :cond_1

    const/4 v6, 0x5

    if-lt v5, v6, :cond_0

    goto :goto_1

    .line 4629
    :cond_0
    aget-object v6, p1, v1

    invoke-virtual {v6}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    mul-int/lit8 v7, v5, 0x4

    add-int/lit8 v8, v7, 0x0

    .line 4630
    iget v9, v6, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    mul-float/2addr v9, v3

    float-to-int v9, v9

    aput v9, v2, v8

    add-int/lit8 v8, v7, 0x1

    .line 4631
    iget v9, v6, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    mul-float/2addr v9, v4

    float-to-int v9, v9

    aput v9, v2, v8

    add-int/lit8 v8, v7, 0x2

    .line 4632
    iget v9, v6, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    mul-float/2addr v9, v3

    float-to-int v9, v9

    aput v9, v2, v8

    add-int/lit8 v7, v7, 0x3

    .line 4633
    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    mul-float/2addr v6, v4

    float-to-int v6, v6

    aput v6, v2, v7

    add-int/lit8 v5, v5, 0x1

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4636
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    invoke-virtual {p1, v2, v5}, Lcom/android/camera/APSProcessorItem;->setFaces([II)V

    goto :goto_2

    .line 4638
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/APSProcessorItem;->setFaces([II)V

    .line 4640
    :goto_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isFaceBeautyOn()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 4642
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9800(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "pref_camera2_beauty_skin_key"

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 4643
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "6"

    if-nez p1, :cond_4

    move-object p1, v1

    .line 4645
    :cond_4
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 4647
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$9800(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "pref_camera2_bokeh_beauty_key"

    invoke-virtual {v2, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    move-object v1, v2

    .line 4649
    :goto_3
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "auto"

    .line 4650
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p1, 0x6

    move v1, p1

    .line 4654
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "APSCaptureCallback isFaceBeautyOn, beauty_skin = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",beauty_bokeh="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4655
    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_7

    goto :goto_4

    .line 4658
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    invoke-virtual {p1, v1, v1, v1}, Lcom/android/camera/APSProcessorItem;->setBeautyParams(III)V

    goto :goto_5

    .line 4656
    :cond_8
    :goto_4
    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object v0

    invoke-virtual {v0, p1, p1, p1}, Lcom/android/camera/APSProcessorItem;->setBeautyParams(III)V

    .line 4663
    :cond_9
    :goto_5
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isFrontBokehOn()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 4664
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9800(Lcom/android/camera/CaptureModule;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "pref_camera2_front_boken_key"

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 4665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "APSCaptureCallback isFrontBokehOn, frontblur = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4666
    iget-object v0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/APSProcessorItem;->setSingleBlurParams(I)V

    .line 4670
    :cond_a
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 4671
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 4673
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, v2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 4674
    iget-object v3, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object v3

    invoke-virtual {v3, p1, v2, v0, v1}, Lcom/android/camera/APSProcessorItem;->setMetaData(IIJ)V

    .line 4675
    iget-object v3, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p3, v3, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    .line 4676
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "APSCaptureCallback onCaptureCompleted, frame number:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/hardware/camera2/TotalCaptureResult;->getFrameNumber()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, "ExosureTime = "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ", LinearGain = "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", ev = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mOrientation = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    .line 4678
    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4676
    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    const-string p1, "APSCaptureCallback onCaptureFailed"

    const-string p2, "CAM_CaptureModule"

    .line 4685
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4686
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p3, 0x0

    iput-boolean p3, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 4687
    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$8302(Lcom/android/camera/CaptureModule;Z)Z

    .line 4688
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$8102(Lcom/android/camera/CaptureModule;Z)Z

    .line 4689
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, p3}, Lcom/android/camera/CaptureModule;->access$8402(Lcom/android/camera/CaptureModule;Z)Z

    .line 4690
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->hideThumbnailPreviewAnimation()V

    const-string p1, "captureStillPictureForCommon onCaptureFailed"

    .line 4691
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4692
    iget-object p0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "APSCaptureCallback onCaptureSequenceCompleted"

    .line 4705
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4707
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 4708
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    iget-object p1, p1, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2, p3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 4709
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    iget-object p2, p2, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 4710
    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p2

    iget-object p3, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p3}, Lcom/android/camera/CaptureModule;->access$7200(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object p3

    iget-object p4, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p4}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p4

    .line 4709
    invoke-virtual {p1, p2, p3, p4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4717
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 4715
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 4713
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 4719
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 4720
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    iget-wide p2, p2, Lcom/android/camera/CaptureModule;->mCaptureStartTime:J

    invoke-virtual {p1, p2, p3}, Lcom/android/camera/CaptureModule$NamedImages;->nameNewImage(J)V

    .line 4721
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$5800(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$NamedImages;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule$NamedImages;->getNextNameEntity()Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    .line 4722
    :cond_1
    iget-object p1, p1, Lcom/android/camera/CaptureModule$NamedImages$NamedEntity;->title:Ljava/lang/String;

    .line 4723
    :goto_1
    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/camera/APSProcessorItem;->setJpegName(Ljava/lang/String;)V

    .line 4725
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/APSProcessorItem;->getFrameNumbers()I

    move-result p1

    .line 4726
    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/camera/APSProcessorItem;->wantImagesNum(I)V

    .line 4735
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 p2, 0xb

    if-eq p1, p2, :cond_4

    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    .line 4736
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    goto :goto_2

    .line 4739
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAPSService()Lcom/android/camera/APSService;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/camera/APSService;->doAPSProcess(Lcom/android/camera/APSProcessorItem;)V

    goto :goto_3

    .line 4737
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAPSService()Lcom/android/camera/APSService;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p2}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/camera/APSService;->doAPSItemProcess(Lcom/android/camera/APSProcessorItem;)V

    .line 4743
    :goto_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    .line 4744
    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mImageReceived:Z

    .line 4745
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 4746
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 4747
    :cond_5
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    .line 4748
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 4749
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p2, Lcom/android/camera/CaptureModule$44$1;

    invoke-direct {p2, p0}, Lcom/android/camera/CaptureModule$44$1;-><init>(Lcom/android/camera/CaptureModule$44;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4761
    iget-object p1, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    .line 4763
    :cond_6
    iget-object p0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$8500(Lcom/android/camera/CaptureModule;)V

    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "APSCaptureCallback onCaptureStarted"

    .line 4698
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4699
    iget-object p0, p0, Lcom/android/camera/CaptureModule$44;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/camera/CaptureModule;->mCaptureResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-void
.end method
