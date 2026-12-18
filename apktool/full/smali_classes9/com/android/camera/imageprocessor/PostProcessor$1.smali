.class Lcom/android/camera/imageprocessor/PostProcessor$1;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/PostProcessor;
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

    .line 391
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    const-string p1, "CAM_PostProcessor"

    const-string p2, "onCaptureCompleted"

    .line 397
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getIsupdateThumbnailFromPreview()Z

    move-result p1

    if-nez p1, :cond_0

    .line 400
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 402
    :cond_0
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureModule;->setIsupdateThumbnailFromPreview(Z)V

    .line 403
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1400(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 p2, 0xb

    if-gt p1, p2, :cond_1

    .line 404
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$1400(Lcom/android/camera/imageprocessor/PostProcessor;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 406
    :cond_1
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$400(Lcom/android/camera/imageprocessor/PostProcessor;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 407
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p0, p3}, Lcom/android/camera/imageprocessor/PostProcessor;->access$502(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    goto :goto_0

    .line 409
    :cond_2
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {p0, p3}, Lcom/android/camera/imageprocessor/PostProcessor;->onMetaAvailable(Landroid/hardware/camera2/TotalCaptureResult;)V

    :goto_0
    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    const-string p0, "CAM_PostProcessor"

    const-string p1, "onCaptureFailed"

    .line 417
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
    .locals 0

    const-string p1, "CAM_PostProcessor"

    const-string p2, "onCaptureSequenceCompleted"

    .line 423
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/android/camera/CaptureModule;->mCaptureCompleted:Z

    .line 425
    iget-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {p1}, Lcom/android/camera/imageprocessor/PostProcessor;->isFilterOn()Z

    move-result p1

    if-nez p1, :cond_0

    .line 426
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$1;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-static {p0}, Lcom/android/camera/imageprocessor/PostProcessor;->access$100(Lcom/android/camera/imageprocessor/PostProcessor;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    :cond_0
    return-void
.end method
