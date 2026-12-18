.class Lcom/android/camera/CaptureModule$19;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->storageFirstRun()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "CAM_CaptureModule"

    const-string v1, "set default ad card path"

    .line 2277
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2278
    iget-object v0, p0, Lcom/android/camera/CaptureModule$19;->this$0:Lcom/android/camera/CaptureModule;

    const-string v1, "1"

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$5500(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V

    .line 2279
    iget-object p0, p0, Lcom/android/camera/CaptureModule$19;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    return-void
.end method
