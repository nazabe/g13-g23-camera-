.class Lcom/android/camera/CaptureModule$27;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->createCaptureSession()V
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

    .line 2804
    iput-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    const-string p1, "CAM_CaptureModule"

    const-string v0, "cameracapturesession - onClosed"

    .line 2888
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2889
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->setIsClsoeSessioning(Z)V

    .line 2890
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7500(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureModule$PreviewDataListener;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2891
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7600(Lcom/android/camera/CaptureModule;)Landroid/media/ImageReader;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2892
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7600(Lcom/android/camera/CaptureModule;)Landroid/media/ImageReader;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/ImageReader;->close()V

    .line 2893
    iget-object p0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CaptureModule;->access$7602(Lcom/android/camera/CaptureModule;Landroid/media/ImageReader;)Landroid/media/ImageReader;

    :cond_0
    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    const-string p1, "CAM_CaptureModule"

    const-string v0, "cameracapturesession - onConfigureFailed"

    .line 2873
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2874
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->setIsClsoeSessioning(Z)V

    .line 2875
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$3500(Lcom/android/camera/CaptureModule;)I

    move-result p1

    const/4 v0, -0x5

    if-ne p1, v0, :cond_0

    return-void

    .line 2876
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, -0x2

    invoke-static {p1, v0}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    .line 2877
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isPauseForQuickChangeModule()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2878
    iget-object p0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    return-void

    .line 2881
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6900(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    if-nez p1, :cond_2

    .line 2882
    iget-object p0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->createSession()V

    :cond_2
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 10

    .line 2808
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$6302(Lcom/android/camera/CaptureModule;Z)Z

    .line 2809
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$3600(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-eqz v0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 2812
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v2, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const-string v2, "CAM_CaptureModule"

    if-nez v0, :cond_1

    .line 2813
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/android/camera/CameraActivity;->mCreateSessionEndTime:J

    .line 2814
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v6, Lcom/android/camera/CameraActivity;->mCreateSessionEndTime:J

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v8, Lcom/android/camera/CameraActivity;->mCreateSessionStartTime:J

    sub-long/2addr v6, v8

    sput-wide v6, Lcom/android/camera/CameraActivity;->mCreateSessionRunTime:J

    .line 2815
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[launching time] createSession - , runtime = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v3}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v6, Lcom/android/camera/CameraActivity;->mCreateSessionRunTime:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const-string v0, "cameracapturesession - onConfigured"

    .line 2817
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2819
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$6402(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 2820
    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$6502(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 2821
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isPauseForQuickChangeModule()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2822
    iget-object p0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p1, -0x2

    invoke-static {p0, p1}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    return-void

    .line 2826
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6600(Lcom/android/camera/CaptureModule;)V

    .line 2828
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6700(Lcom/android/camera/CaptureModule;)V

    .line 2830
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureModule;->access$702(Lcom/android/camera/CaptureModule;Z)Z

    .line 2831
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    iput-boolean v1, p1, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 2833
    invoke-static {p1, v1}, Lcom/android/camera/CaptureModule;->access$1302(Lcom/android/camera/CaptureModule;I)I

    .line 2836
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    const/4 v3, 0x1

    xor-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 2837
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 2838
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setTransformMatrix()V

    .line 2839
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    iput v1, p1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    .line 2841
    :cond_3
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    .line 2842
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 2845
    :cond_4
    :try_start_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6800(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6900(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2846
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7000(Lcom/android/camera/CaptureModule;)V

    .line 2847
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v1}, Lcom/android/camera/CaptureModule;->access$3502(Lcom/android/camera/CaptureModule;I)I

    goto :goto_0

    :cond_5
    const-string p1, "mCaptureSession.setRepeatingRequest"

    .line 2849
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2850
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$7100(Lcom/android/camera/CaptureModule;)Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object v6, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v6}, Lcom/android/camera/CaptureModule;->access$7100(Lcom/android/camera/CaptureModule;)Landroid/util/Size;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-virtual {p1, v0, v6}, Lcom/android/camera/CaptureUI;->setPreviewSize(II)Z

    .line 2853
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    sget-wide v6, Lcom/android/camera/CameraActivity;->mLaunchCameraTime:J

    cmp-long p1, v6, v4

    if-nez p1, :cond_7

    const-string p1, "[launching time] startPreview +"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2854
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/android/camera/CameraActivity;->mStartPreviewStartTime:J

    .line 2855
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$6400(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    iget-object v0, v0, Lcom/android/camera/CaptureModule;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 2856
    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$7200(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v4, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v4}, Lcom/android/camera/CaptureModule;->access$4600(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v4

    .line 2855
    invoke-virtual {p1, v0, v2, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    .line 2858
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$7300(Lcom/android/camera/CaptureModule;)V

    .line 2859
    iget-object p1, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_8

    move v1, v3

    :cond_8
    invoke-virtual {p1, v1}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2866
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception p1

    .line 2864
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception p1

    .line 2862
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 2868
    :goto_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$27;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$7400(Lcom/android/camera/CaptureModule;)V

    :cond_9
    :goto_2
    return-void
.end method
