.class Lcom/android/camera/CaptureModule$71$2;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$71;->onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$71;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$71;)V
    .locals 0

    .line 7963
    iput-object p1, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 7966
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->clearFocus()V

    .line 7967
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->resetPauseButton()V

    .line 7968
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/camera/CaptureModule;->access$12502(Lcom/android/camera/CaptureModule;J)J

    .line 7969
    iget-object v0, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/CaptureModule;->access$12602(Lcom/android/camera/CaptureModule;J)J

    .line 7970
    iget-object p0, p0, Lcom/android/camera/CaptureModule$71$2;->this$1:Lcom/android/camera/CaptureModule$71;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$71;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$12700(Lcom/android/camera/CaptureModule;)V

    return-void
.end method
