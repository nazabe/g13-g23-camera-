.class Lcom/android/camera/CaptureModule$66;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onPreviewDataReady()V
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

    .line 7454
    iput-object p1, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "CAM_CaptureModule"

    const-string v1, "onPreviewDataReady call activity to update strorage space and hint"

    .line 7457
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7458
    iget-object v0, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$11700(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 7459
    iget-object v0, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$11800(Lcom/android/camera/CaptureModule;)V

    goto :goto_0

    .line 7461
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$11900(Lcom/android/camera/CaptureModule;)V

    .line 7463
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->reInitUI()V

    .line 7464
    iget-object p0, p0, Lcom/android/camera/CaptureModule$66;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    return-void
.end method
