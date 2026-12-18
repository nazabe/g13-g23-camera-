.class Lcom/android/camera/CaptureModule$46$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$46;->onImageAvailable(Landroid/media/ImageReader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$46;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$46;)V
    .locals 0

    .line 5313
    iput-object p1, p0, Lcom/android/camera/CaptureModule$46$1;->this$1:Lcom/android/camera/CaptureModule$46;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5316
    iget-object v0, p0, Lcom/android/camera/CaptureModule$46$1;->this$1:Lcom/android/camera/CaptureModule$46;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9900(Lcom/android/camera/CaptureModule;)Lcom/android/camera/ui/RotateTextToast;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5317
    iget-object v0, p0, Lcom/android/camera/CaptureModule$46$1;->this$1:Lcom/android/camera/CaptureModule$46;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$9900(Lcom/android/camera/CaptureModule;)Lcom/android/camera/ui/RotateTextToast;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/RotateTextToast;->cancel()V

    .line 5318
    iget-object v0, p0, Lcom/android/camera/CaptureModule$46$1;->this$1:Lcom/android/camera/CaptureModule$46;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$9902(Lcom/android/camera/CaptureModule;Lcom/android/camera/ui/RotateTextToast;)Lcom/android/camera/ui/RotateTextToast;

    .line 5320
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$46$1;->this$1:Lcom/android/camera/CaptureModule$46;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$46;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->stopShutterButtonLoading()V

    return-void
.end method
