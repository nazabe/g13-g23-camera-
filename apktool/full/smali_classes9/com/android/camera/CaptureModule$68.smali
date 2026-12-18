.class Lcom/android/camera/CaptureModule$68;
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

    .line 7504
    iput-object p1, p0, Lcom/android/camera/CaptureModule$68;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 7508
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$68;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/CaptureModule;->access$12200(Lcom/android/camera/CaptureModule;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "CAM_CaptureModule"

    const-string v1, "setUpMediaRecorder fail,restart session"

    .line 7510
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7511
    iget-object p0, p0, Lcom/android/camera/CaptureModule$68;->this$0:Lcom/android/camera/CaptureModule;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureModule;->restartSession(Z)V

    :goto_0
    return-void
.end method
