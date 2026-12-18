.class Lcom/android/camera/CaptureUI$52;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->changeButtonsForControlPanel(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$status:I

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3013
    iput-object p1, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$52;->val$visible:Z

    iput p3, p0, Lcom/android/camera/CaptureUI$52;->val$status:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 3016
    iget-boolean v0, p0, Lcom/android/camera/CaptureUI$52;->val$visible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 3017
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    .line 3018
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 3019
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 3021
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    .line 3022
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const-string v3, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {v2, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3023
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v4, "pref_camera2_video_face_beauty_control_key"

    invoke-virtual {v3, v4}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3024
    iget-object v4, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v4

    const/4 v5, 0x1

    const-string v6, "manual"

    if-nez v4, :cond_2

    if-eqz v2, :cond_1

    .line 3025
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3026
    iget-object v4, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v4

    check-cast v4, Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v4, v5}, Lcom/android/camera/AutoPhotoModuleProxy;->setFaceBeautyBtnVisible(Z)V

    goto :goto_0

    .line 3028
    :cond_1
    iget-object v4, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v4

    check-cast v4, Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v4, v1}, Lcom/android/camera/AutoPhotoModuleProxy;->setFaceBeautyBtnVisible(Z)V

    .line 3031
    :cond_2
    :goto_0
    iget-object v4, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v4}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v4

    const/16 v7, 0xc

    if-ne v4, v7, :cond_4

    if-eqz v2, :cond_3

    .line 3032
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 3033
    iget-object v2, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    check-cast v2, Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {v2, v5}, Lcom/android/camera/BackBokehModuleProxy;->setFaceBeautyBtnVisible(Z)V

    goto :goto_1

    .line 3035
    :cond_3
    iget-object v2, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    check-cast v2, Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {v2, v1}, Lcom/android/camera/BackBokehModuleProxy;->setFaceBeautyBtnVisible(Z)V

    .line 3038
    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v4, 0x1e

    if-ne v2, v4, :cond_8

    if-eqz v3, :cond_5

    .line 3039
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3040
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/AutoVideoModuleProxy;

    invoke-virtual {v0, v5}, Lcom/android/camera/AutoVideoModuleProxy;->setFaceBeautyBtnVisible(Z)V

    goto :goto_2

    .line 3042
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    check-cast v0, Lcom/android/camera/AutoVideoModuleProxy;

    invoke-virtual {v0, v1}, Lcom/android/camera/AutoVideoModuleProxy;->setFaceBeautyBtnVisible(Z)V

    goto :goto_2

    .line 3047
    :cond_6
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 3048
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 3049
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v2, 0xcc

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 3050
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3000(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FocusIndicator;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 3051
    invoke-interface {v0}, Lcom/android/camera/ui/FocusIndicator;->clear()V

    .line 3052
    :cond_7
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 3055
    :cond_8
    :goto_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/CaptureUI$52;->val$status:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3056
    iget-object v0, p0, Lcom/android/camera/CaptureUI$52;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/camera/CaptureUI$52;->val$visible:Z

    invoke-virtual {v0, p0}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    return-void
.end method
