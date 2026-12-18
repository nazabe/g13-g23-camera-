.class Lcom/android/camera/CaptureModule$MyCameraHandler$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$MyCameraHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$MyCameraHandler;

.field final synthetic val$time:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$MyCameraHandler;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11619
    iput-object p1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->this$1:Lcom/android/camera/CaptureModule$MyCameraHandler;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->val$time:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 11623
    iget-object v0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->this$1:Lcom/android/camera/CaptureModule$MyCameraHandler;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->val$time:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->this$1:Lcom/android/camera/CaptureModule$MyCameraHandler;

    iget-object v2, v2, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->isPlaySound()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CaptureUI;->startCountDown(IZ)V

    .line 11624
    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler$1;->this$1:Lcom/android/camera/CaptureModule$MyCameraHandler;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$MyCameraHandler;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    return-void
.end method
