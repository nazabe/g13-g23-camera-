.class Lcom/android/camera/CaptureModule$86;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->startDualVideoRecorder()V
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

    .line 9585
    iput-object p1, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 9587
    iget-object v0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$14202(Lcom/android/camera/CaptureModule;Z)Z

    .line 9588
    iget-object v0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Lcom/android/camera/CaptureModule;->access$12502(Lcom/android/camera/CaptureModule;J)J

    .line 9589
    iget-object v0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/android/camera/CaptureModule;->access$12602(Lcom/android/camera/CaptureModule;J)J

    .line 9590
    iget-object v0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$12700(Lcom/android/camera/CaptureModule;)V

    .line 9591
    iget-object v0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->keepScreenOn()V

    .line 9592
    iget-object p0, p0, Lcom/android/camera/CaptureModule$86;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v1}, Lcom/android/camera/CaptureModule;->access$13102(Lcom/android/camera/CaptureModule;Z)Z

    return-void
.end method
