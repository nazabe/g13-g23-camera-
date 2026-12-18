.class Lcom/android/camera/CameraActivity$40;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->onModuleSelected(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 4759
    iput-object p1, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 4762
    iget-object v0, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$8200(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->unInit()V

    .line 4763
    iget-object v0, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->clearPrivateUI()V

    .line 4764
    iget-object v0, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->init()V

    .line 4766
    iget-object v0, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$8300(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    iget v2, v1, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    iget v3, v1, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object v1

    const/16 v4, 0xd0

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 4767
    iget-object v1, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$8300(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const-string v0, "CAM_Activity"

    .line 4768
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendMessage("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    iget v2, v2, Lcom/android/camera/CameraActivity;->mLastIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    iget v2, v2, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$40;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4770
    invoke-static {}, Lcom/android/camera/CameraActivity;->access$5200()Ljava/lang/Object;

    move-result-object p0

    monitor-enter p0

    .line 4771
    :try_start_0
    invoke-static {}, Lcom/android/camera/CameraActivity;->access$5308()I

    .line 4772
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
