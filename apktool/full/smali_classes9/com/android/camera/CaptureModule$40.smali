.class Lcom/android/camera/CaptureModule$40;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->captureVideoSnapshot()V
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

    .line 4356
    iput-object p1, p0, Lcom/android/camera/CaptureModule$40;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureVideoSnapshot onCaptureCompleted"

    .line 4362
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    .line 4369
    iget-object p0, p0, Lcom/android/camera/CaptureModule$40;->this$0:Lcom/android/camera/CaptureModule;

    iget-boolean p1, p0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 4370
    iput-boolean p1, p0, Lcom/android/camera/CaptureModule;->mTakingPicture:Z

    .line 4372
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4373
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_quick_zoom_key"

    const-string p2, "on"

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_0
    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureVideoSnapshot onCaptureFailed"

    .line 4376
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "captureVideoSnapshot onCaptureSequenceCompleted"

    .line 4382
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
