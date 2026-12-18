.class Lcom/android/camera/CaptureUI$63;
.super Ljava/util/TimerTask;
.source "CaptureUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->flickerRecordingTime()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 4151
    iput-object p1, p0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4153
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/CaptureUI$63$1;

    invoke-direct {v1, p0}, Lcom/android/camera/CaptureUI$63$1;-><init>(Lcom/android/camera/CaptureUI$63;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
