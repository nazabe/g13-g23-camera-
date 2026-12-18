.class Lcom/android/camera/CaptureModule$CloseCameraThread;
.super Ljava/lang/Thread;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CloseCameraThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method private constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 6594
    iput-object p1, p0, Lcom/android/camera/CaptureModule$CloseCameraThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$1;)V
    .locals 0

    .line 6594
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureModule$CloseCameraThread;-><init>(Lcom/android/camera/CaptureModule;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 6598
    iget-object v0, p0, Lcom/android/camera/CaptureModule$CloseCameraThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$10700(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureModule$CloseCameraThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$11400(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "CAM_CaptureModule"

    const-string v1, "CloseCameraThread sleep"

    .line 6600
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x3e8

    .line 6601
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 6602
    iget-object v0, p0, Lcom/android/camera/CaptureModule$CloseCameraThread;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$10702(Lcom/android/camera/CaptureModule;Z)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6607
    :catch_0
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$CloseCameraThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->closeCamera()V

    return-void
.end method
