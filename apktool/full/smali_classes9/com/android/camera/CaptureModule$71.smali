.class Lcom/android/camera/CaptureModule$71;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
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

    .line 7906
    iput-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    const-string p1, "CAM_CaptureModule"

    const-string v0, "mSessionListener Video onClosed"

    .line 7984
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7985
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->setIsClsoeSessioning(Z)V

    .line 7986
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$13000(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7987
    iget-object p0, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    :cond_0
    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "mSessionListener Video Failed onConfigureFailed!"

    .line 7979
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 6

    const-string v0, "mSessionListener session onConfigured"

    const-string v1, "CAM_CaptureModule"

    .line 7909
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7910
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/android/camera/CaptureModule;->access$6302(Lcom/android/camera/CaptureModule;Z)Z

    .line 7911
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$6502(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 7912
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$6402(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 7913
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setTransformMatrix()V

    .line 7916
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    iput v0, p1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    .line 7918
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$12300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/android/camera/CaptureModule;->access$12400(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 7919
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6500(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    instance-of p1, p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-eqz p1, :cond_1

    .line 7920
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6500(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    iget-object v3, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    .line 7921
    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$12300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object p1

    .line 7922
    iget-object v3, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$6500(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    .line 7923
    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$7200(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v4

    iget-object v5, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v5

    .line 7922
    invoke-virtual {v3, p1, v4, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_0

    .line 7925
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6500(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object v3, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$12300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    .line 7926
    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$7200(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v4

    iget-object v5, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v5}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v5

    .line 7925
    invoke-virtual {p1, v3, v4, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    .line 7928
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_3

    .line 7929
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 7930
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->enableGestures(Z)V

    .line 7931
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 7932
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->hideLongShotToast()V

    .line 7933
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object v3, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    invoke-virtual {p1, v2}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 7934
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7400(Lcom/android/camera/CaptureModule;)V

    .line 7935
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6700(Lcom/android/camera/CaptureModule;)V

    .line 7936
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7300(Lcom/android/camera/CaptureModule;)V

    .line 7937
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$702(Lcom/android/camera/CaptureModule;Z)Z

    .line 7938
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v0, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 7940
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$12800(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 7941
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$12900(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 7942
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance v2, Lcom/android/camera/CaptureModule$71$1;

    invoke-direct {v2, p0}, Lcom/android/camera/CaptureModule$71$1;-><init>(Lcom/android/camera/CaptureModule$71;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string p1, "mSessionListener: Exception"

    .line 7959
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7960
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    goto :goto_2

    :catch_1
    const-string p1, "mSessionListener: IllegalArgumentException"

    .line 7955
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7956
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    goto :goto_2

    :catch_2
    move-exception p1

    .line 7953
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    :catch_3
    move-exception p1

    .line 7951
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 7963
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CaptureModule$71$2;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureModule$71$2;-><init>(Lcom/android/camera/CaptureModule$71;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
