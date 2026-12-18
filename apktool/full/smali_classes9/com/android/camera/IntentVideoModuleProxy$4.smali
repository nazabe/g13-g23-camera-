.class Lcom/android/camera/IntentVideoModuleProxy$4;
.super Ljava/lang/Object;
.source "IntentVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/IntentVideoModuleProxy;->onVideoRecordingStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/IntentVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/IntentVideoModuleProxy;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 247
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/VideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 251
    :cond_1
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setBottomBlockVisible(Z)V

    .line 252
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 253
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/IntentVideoModuleProxy;->getCameraID()I

    move-result v1

    const-string v2, "pref_camera2_video_flashmode_key"

    invoke-virtual {v0, v2, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 254
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/IntentVideoModuleProxy$4;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/IntentVideoModuleProxy;->getCameraID()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/SettingsManager;->isFlashSupported(I)Z

    :cond_2
    return-void
.end method
