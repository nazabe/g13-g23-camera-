.class Lcom/android/camera/CaptureModule$3;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->detectHDRMode(Landroid/hardware/camera2/CaptureResult;)V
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

    .line 1314
    iput-object p1, p0, Lcom/android/camera/CaptureModule$3;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1316
    iget-object v0, p0, Lcom/android/camera/CaptureModule$3;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureModule$3;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->getHDRView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1317
    iget-object v0, p0, Lcom/android/camera/CaptureModule$3;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraUI;->getHDRView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/HDRSwitcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/HDRSwitcher;->changeHDRState(Z)V

    .line 1318
    iget-object p0, p0, Lcom/android/camera/CaptureModule$3;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->cancelRotateToast()V

    :cond_0
    return-void
.end method
