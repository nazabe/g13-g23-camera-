.class Lcom/android/camera/CaptureModule$94;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onSettingsChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;

.field final synthetic val$zoom_value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11356
    iput-object p1, p0, Lcom/android/camera/CaptureModule$94;->this$0:Lcom/android/camera/CaptureModule;

    iput-object p2, p0, Lcom/android/camera/CaptureModule$94;->val$zoom_value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 11358
    iget-object v0, p0, Lcom/android/camera/CaptureModule$94;->val$zoom_value:Ljava/lang/String;

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 11359
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 11360
    iget-object v0, p0, Lcom/android/camera/CaptureModule$94;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 11362
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 11363
    iget-object v0, p0, Lcom/android/camera/CaptureModule$94;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto :goto_0

    .line 11366
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureModule$94;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 11367
    iget-object v0, p0, Lcom/android/camera/CaptureModule$94;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 11369
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureModule$94;->val$zoom_value:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 11370
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_ruler_view_key"

    const-string v1, "off"

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_3
    return-void
.end method
