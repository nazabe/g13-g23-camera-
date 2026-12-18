.class Lcom/android/camera/CaptureModule$72;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->startRecordingVideo()Z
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

    .line 8113
    iput-object p1, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 8115
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_0

    .line 8116
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->startTimeLapsButtonAnim(Z)V

    .line 8119
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->resetTrackingFocus()V

    .line 8120
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->clearFocus()V

    .line 8121
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->resetPauseButton()V

    .line 8122
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/camera/CaptureModule;->access$12502(Lcom/android/camera/CaptureModule;J)J

    .line 8123
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/CaptureModule;->access$12602(Lcom/android/camera/CaptureModule;J)J

    .line 8124
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$12700(Lcom/android/camera/CaptureModule;)V

    .line 8125
    iget-object v0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->keepScreenOn()V

    .line 8126
    iget-object p0, p0, Lcom/android/camera/CaptureModule$72;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule;->access$13102(Lcom/android/camera/CaptureModule;Z)Z

    return-void
.end method
