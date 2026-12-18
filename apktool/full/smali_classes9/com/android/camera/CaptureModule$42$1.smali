.class Lcom/android/camera/CaptureModule$42$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$42;->onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$42;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$42;)V
    .locals 0

    .line 4562
    iput-object p1, p0, Lcom/android/camera/CaptureModule$42$1;->this$1:Lcom/android/camera/CaptureModule$42;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 4564
    iget-object p0, p0, Lcom/android/camera/CaptureModule$42$1;->this$1:Lcom/android/camera/CaptureModule$42;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$42;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ManualPhotoModuleProxy;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/ManualPhotoModuleProxy;->setFullLayoutVisibility(Z)V

    return-void
.end method
