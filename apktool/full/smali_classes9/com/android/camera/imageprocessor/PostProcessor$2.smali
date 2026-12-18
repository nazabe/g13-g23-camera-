.class Lcom/android/camera/imageprocessor/PostProcessor$2;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/imageprocessor/PostProcessor;->reprocessImage(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;)V
    .locals 0

    .line 586
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$2;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p0, "CAM_PostProcessor"

    const-string p1, "reprocessImage onCaptureCompleted"

    .line 591
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    const-string p0, "CAM_PostProcessor"

    const-string p1, "reprocessImage onCaptureFailed"

    .line 598
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p1, "CAM_PostProcessor"

    const-string p2, "reprocessImage onCaptureSequenceCompleted"

    .line 604
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$2;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    return-void
.end method
