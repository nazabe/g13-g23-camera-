.class Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)V
    .locals 0

    .line 1095
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1097
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    invoke-static {v0}, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->access$200(Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1099
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    invoke-static {v1}, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->access$200(Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const-string v0, "CAM_CaptureModule"

    const-string v1, "call activity to update strorage space and hint"

    .line 1103
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1104
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    .line 1105
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$300(Lcom/android/camera/CaptureModule;)[B

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread$1;->this$1:Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$MediaSaveNotifyThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$300(Lcom/android/camera/CaptureModule;)[B

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/android/camera/CameraActivity;->updateThumbnail([BZ)V

    :cond_1
    return-void
.end method
