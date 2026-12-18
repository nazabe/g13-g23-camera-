.class Lcom/android/camera/CaptureModule$47;
.super Lcom/android/camera/CaptureModule$ImageAvailableListener;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->setUpAPSCameraOutputs()V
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

    .line 5417
    iput-object p1, p0, Lcom/android/camera/CaptureModule$47;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Lcom/android/camera/CaptureModule$ImageAvailableListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 1

    .line 5420
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    .line 5421
    iget-object v0, p0, Lcom/android/camera/CaptureModule$47;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5424
    iget-object p0, p0, Lcom/android/camera/CaptureModule$47;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/APSProcessorItem;->onAPSImageAvailableForLongShot(Landroid/media/Image;)V

    .line 5425
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    goto :goto_0

    .line 5429
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$47;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$9400(Lcom/android/camera/CaptureModule;)Lcom/android/camera/APSProcessorItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/APSProcessorItem;->onAPSImageAvailable(Landroid/media/Image;)V

    :goto_0
    return-void
.end method
