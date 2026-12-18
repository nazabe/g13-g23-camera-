.class Lcom/android/camera/CaptureModule$41$2;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$41;->onCaptureSequenceCompleted(Landroid/hardware/camera2/CameraCaptureSession;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$41;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$41;)V
    .locals 0

    .line 4461
    iput-object p1, p0, Lcom/android/camera/CaptureModule$41$2;->this$1:Lcom/android/camera/CaptureModule$41;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 4464
    iget-object v0, p0, Lcom/android/camera/CaptureModule$41$2;->this$1:Lcom/android/camera/CaptureModule$41;

    iget-object v0, v0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4465
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41$2;->this$1:Lcom/android/camera/CaptureModule$41;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->unlockFocus()V

    return-void
.end method
