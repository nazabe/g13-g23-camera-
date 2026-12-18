.class Lcom/android/camera/CaptureModule$SelfieThread;
.super Ljava/lang/Thread;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelfieThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method private constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 1067
    iput-object p1, p0, Lcom/android/camera/CaptureModule$SelfieThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$1;)V
    .locals 0

    .line 1067
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureModule$SelfieThread;-><init>(Lcom/android/camera/CaptureModule;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-wide/16 v0, 0x2a8

    .line 1070
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1071
    iget-object v0, p0, Lcom/android/camera/CaptureModule$SelfieThread;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureModule$SelfieThread$1;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureModule$SelfieThread$1;-><init>(Lcom/android/camera/CaptureModule$SelfieThread;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1078
    :catch_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$SelfieThread;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule;->access$102(Lcom/android/camera/CaptureModule;Lcom/android/camera/CaptureModule$SelfieThread;)Lcom/android/camera/CaptureModule$SelfieThread;

    return-void
.end method
