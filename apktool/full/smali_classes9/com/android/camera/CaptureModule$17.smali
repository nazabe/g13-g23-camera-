.class Lcom/android/camera/CaptureModule$17;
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

    .line 1926
    iput-object p1, p0, Lcom/android/camera/CaptureModule$17;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    .line 1943
    invoke-super {p0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V

    const-string p0, "CAM_CaptureModule"

    const-string p1, "[DualView] mDualViewCaptureSessionStateCallback_2: onClosed"

    .line 1944
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    const-string p0, "CAM_CaptureModule"

    const-string p1, "[DualView] createCaptureSession: onConfigureFailed"

    .line 1937
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    const-string v0, "CAM_CaptureModule"

    const-string v1, "[DualView] mDualViewCaptureSessionStateCallback_2: onConfigured"

    .line 1929
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    iget-object v0, p0, Lcom/android/camera/CaptureModule$17;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$5302(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 1931
    iget-object p1, p0, Lcom/android/camera/CaptureModule$17;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$5300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1932
    iget-object p0, p0, Lcom/android/camera/CaptureModule$17;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$5300(Lcom/android/camera/CaptureModule;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/camera/CaptureModule;->access$5400(Lcom/android/camera/CaptureModule;Landroid/hardware/camera2/CameraCaptureSession;)V

    :cond_0
    return-void
.end method
