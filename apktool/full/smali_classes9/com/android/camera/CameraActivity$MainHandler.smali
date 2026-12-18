.class Lcom/android/camera/CameraActivity$MainHandler;
.super Landroid/os/Handler;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Landroid/os/Looper;)V
    .locals 0

    .line 960
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 961
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 966
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    const-string v2, "CAM_Activity"

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_2

    :pswitch_0
    const-string p1, "camera finish 2mins"

    .line 977
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 981
    :pswitch_1
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    iput-boolean v0, p0, Lcom/android/camera/CameraActivity;->guesture_flag:Z

    goto/16 :goto_2

    .line 997
    :pswitch_2
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    goto/16 :goto_2

    .line 1001
    :pswitch_3
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2100(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ScreenTextView;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1002
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$2100(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ScreenTextView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/ScreenTextView;->clearScreenDimText()V

    goto/16 :goto_2

    .line 1024
    :pswitch_4
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->hideThumbnailPreviewAnimation()V

    goto/16 :goto_2

    .line 1012
    :pswitch_5
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 1013
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eq p1, v1, :cond_2

    .line 1014
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->isReviewImageVisiable()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1015
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 1017
    :cond_2
    :goto_1
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 1018
    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-eq p1, v1, :cond_3

    .line 1019
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 1021
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_ruler_view_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2

    :pswitch_6
    const-string p1, "MainHandler case : HIDE_PREVIEW_COVER"

    .line 1007
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    goto :goto_2

    .line 985
    :pswitch_7
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->clearScreen()V

    goto :goto_2

    .line 989
    :pswitch_8
    iget-object p1, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/tabedit/CameraTabEditView;

    sget-boolean p1, Lcom/android/camera/ui/tabedit/CameraTabEditView;->isLongClickModule:Z

    if-nez p1, :cond_6

    .line 990
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    goto :goto_2

    .line 973
    :cond_4
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onSwitchSavePath()V

    goto :goto_2

    .line 968
    :cond_5
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 969
    iget-object p0, p0, Lcom/android/camera/CameraActivity$MainHandler;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    :cond_6
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0xc9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xcf
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
