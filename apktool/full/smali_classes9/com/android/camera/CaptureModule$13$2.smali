.class Lcom/android/camera/CaptureModule$13$2;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$13;->onError(Landroid/hardware/camera2/CameraDevice;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$13;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$13;)V
    .locals 0

    .line 1769
    iput-object p1, p0, Lcom/android/camera/CaptureModule$13$2;->this$1:Lcom/android/camera/CaptureModule$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1772
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13$2;->this$1:Lcom/android/camera/CaptureModule$13;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1773
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$13$2;->this$1:Lcom/android/camera/CaptureModule$13;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$3500(Lcom/android/camera/CaptureModule;)I

    move-result v0

    const/4 v1, -0x5

    if-ne v0, v1, :cond_1

    .line 1774
    iget-object p0, p0, Lcom/android/camera/CaptureModule$13$2;->this$1:Lcom/android/camera/CaptureModule$13;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$13;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    :cond_1
    return-void
.end method
