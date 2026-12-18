.class Lcom/android/camera/CaptureModule$59;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onResumeAfterSuper()V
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

    .line 6745
    iput-object p1, p0, Lcom/android/camera/CaptureModule$59;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 6748
    iget-object v0, p0, Lcom/android/camera/CaptureModule$59;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/CaptureModule$59;->this$0:Lcom/android/camera/CaptureModule;

    .line 6749
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    if-eq v1, v3, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v4

    .line 6748
    :goto_0
    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 6750
    iget-object v0, p0, Lcom/android/camera/CaptureModule$59;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/android/camera/CaptureModule$59;->this$0:Lcom/android/camera/CaptureModule;

    .line 6751
    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-eq p0, v3, :cond_1

    goto :goto_1

    :cond_1
    move v2, v4

    .line 6750
    :goto_1
    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    return-void
.end method
