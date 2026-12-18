.class Lcom/android/camera/CaptureModule$37;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->captureStillPictureForLongExpo(Landroid/hardware/camera2/CaptureRequest$Builder;)V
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

    .line 4093
    iput-object p1, p0, Lcom/android/camera/CaptureModule$37;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureStillPictureForLongExpo onCaptureCompleted"

    .line 4108
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureStillPictureForLongExpo onCaptureFailed"

    .line 4115
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p1, "CAM_CaptureModule"

    const-string p2, "captureStillPictureForLongExpo onCaptureSequenceCompleted"

    .line 4121
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4122
    iget-object p1, p0, Lcom/android/camera/CaptureModule$37;->this$0:Lcom/android/camera/CaptureModule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    .line 4123
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$8100(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 4124
    iget-object p1, p0, Lcom/android/camera/CaptureModule$37;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 4126
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$37;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 4098
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "captureStillPictureForLongExpo onCaptureStarted: "

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p5, "CAM_CaptureModule"

    invoke-static {p5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4099
    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p2, p1}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/32 p5, 0x1f78a40

    cmp-long p1, p1, p5

    if-nez p1, :cond_0

    .line 4100
    iget-object p0, p0, Lcom/android/camera/CaptureModule$37;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, p3, p4}, Lcom/android/camera/CaptureModule;->access$8002(Lcom/android/camera/CaptureModule;J)J

    :cond_0
    return-void
.end method
