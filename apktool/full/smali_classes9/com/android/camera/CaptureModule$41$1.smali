.class Lcom/android/camera/CaptureModule$41$1;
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

    .line 4451
    iput-object p1, p0, Lcom/android/camera/CaptureModule$41$1;->this$1:Lcom/android/camera/CaptureModule$41;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 4455
    iget-object p0, p0, Lcom/android/camera/CaptureModule$41$1;->this$1:Lcom/android/camera/CaptureModule$41;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$41;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->clearFocus()V

    return-void
.end method
