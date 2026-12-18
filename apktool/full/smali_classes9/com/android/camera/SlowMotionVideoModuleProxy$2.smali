.class Lcom/android/camera/SlowMotionVideoModuleProxy$2;
.super Ljava/lang/Object;
.source "SlowMotionVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/SlowMotionVideoModuleProxy;->onVideoRecordingStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 203
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->access$000(Lcom/android/camera/SlowMotionVideoModuleProxy;)Ljava/util/List;

    move-result-object v0

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    goto :goto_0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 210
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/SlowMotionVideoModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_video_flashmode_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 211
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$2;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->isFlashSupported(I)Z

    :cond_1
    return-void
.end method
