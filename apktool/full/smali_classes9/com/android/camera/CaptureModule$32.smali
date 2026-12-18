.class Lcom/android/camera/CaptureModule$32;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->updateThumbnailFromPreview()V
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

    .line 3767
    iput-object p1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3771
    invoke-static {}, Lcom/android/camera/CaptureModule;->access$7700()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 3772
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;Z)V

    .line 3773
    iget-object v1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3774
    iget-object v1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$7800(Lcom/android/camera/CaptureModule;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 3775
    iget-object v1, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/camera/CaptureModule;->access$7802(Lcom/android/camera/CaptureModule;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 3777
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$32;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->stopShutterButtonLoading()V

    .line 3778
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
