.class Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Lcom/android/camera/CaptureModule$PreviewDataListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewDataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 408
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 3

    const-string v0, "CAM_WidePanoModule"

    .line 416
    :try_start_0
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    const-string v1, "[panwei]onImageAvailable: acquireNextImage"

    .line 417
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_0

    const-string p0, "ImageReader#acquireNextImage() is null."

    .line 419
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 422
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onImageAvailable: capture st = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 424
    new-instance v1, Lcom/morphoinc/app/sdk/Camera2Image;

    invoke-direct {v1, p1}, Lcom/morphoinc/app/sdk/Camera2Image;-><init>(Landroid/media/Image;)V

    .line 425
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->onSaveImage(Lcom/morphoinc/app/sdk/CaptureImage;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "[panwei]onImageAvailable:in capture  unuseImage --->close!"

    .line 427
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    invoke-virtual {v1}, Lcom/morphoinc/app/sdk/CaptureImage;->close()V

    goto :goto_0

    .line 431
    :cond_1
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 432
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    :cond_2
    const-string p0, "[panwei]onImageAvailable: not in capture --->close!"

    .line 434
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "onImageAvailable error msg:"

    .line 438
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public onPreviewData([B)V
    .locals 0

    .line 0
    return-void
.end method
