.class Lcom/android/camera/CameraActivity$MyBackgroundHandler;
.super Landroid/os/Handler;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyBackgroundHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Landroid/os/Looper;)V
    .locals 0

    .line 2797
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2798
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 2803
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 2804
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xd0

    if-eq v0, v1, :cond_2

    const/16 p1, 0x7d8

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string p1, "CAM_Activity"

    const-string v0, "MyBackgroundHandler handleMessage, CHANGE_MODULE_PROXY_GETBLURIMAGE"

    .line 2818
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2819
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, p1, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2820
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, p1, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/camera/CameraActivity;->access$5402(Lcom/android/camera/CameraActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 2823
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;

    invoke-direct {v0, p0}, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;-><init>(Lcom/android/camera/CameraActivity$MyBackgroundHandler;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_2
    const-string v0, "CAM_Activity"

    .line 2806
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MyBackgroundHandler handleMessage ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2807
    invoke-static {}, Lcom/android/camera/CameraActivity;->access$5200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2808
    :try_start_0
    invoke-static {}, Lcom/android/camera/CameraActivity;->access$5310()I

    .line 2809
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2810
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget v1, p1, Landroid/os/Message;->arg2:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/camera/IModuleProxy;

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraActivity;->selectModuleToReset(ILcom/android/camera/IModuleProxy;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2812
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->waitCameraHandlerDone()Z

    :cond_3
    const-string p0, "CAM_Activity"

    .line 2814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "exit while("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 2809
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
