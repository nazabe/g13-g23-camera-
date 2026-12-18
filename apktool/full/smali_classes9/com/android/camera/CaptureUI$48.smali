.class Lcom/android/camera/CaptureUI$48;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->enableZoom(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$enable:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2894
    iput-object p1, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$48;->val$enable:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2897
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2898
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2899
    iget-boolean v2, p0, Lcom/android/camera/CaptureUI$48;->val$enable:Z

    if-eqz v2, :cond_5

    .line 2900
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2901
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v4, :cond_0

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2902
    invoke-virtual {v2}, Lcom/android/camera/CaptureUI;->isMoreTabDragViewVisiable()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2903
    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v2, v3}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 2904
    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result v2

    .line 2905
    iget-object v5, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v5, v2}, Lcom/android/camera/CaptureUI;->setZoomTextValue(F)V

    .line 2907
    :cond_0
    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getTargetModuleIndex()I

    move-result v2

    const/4 v5, -0x1

    if-eq v2, v5, :cond_6

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2908
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getTargetModuleIndex()I

    move-result v2

    const/16 v5, 0x8

    if-eq v2, v5, :cond_6

    .line 2909
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2910
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    if-eq v2, v4, :cond_6

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2911
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v4, 0x22

    if-eq v2, v4, :cond_6

    .line 2912
    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v4, 0x15

    if-eq v2, v4, :cond_1

    iget-object v2, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    .line 2913
    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v2

    const/16 v4, 0x23

    if-ne v2, v4, :cond_4

    :cond_1
    const-string v2, "on"

    .line 2914
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "PIP"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2915
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 2916
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 2917
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    goto :goto_0

    .line 2918
    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "SS"

    if-eqz v2, :cond_3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2919
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->setZoomPostionBtmSS()V

    .line 2920
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionBtmSS()V

    goto :goto_0

    :cond_3
    const-string v2, "off"

    .line 2921
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2922
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->setZoomPostionTopSS()V

    .line 2923
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionTopSS()V

    .line 2926
    :cond_4
    :goto_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v3}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto :goto_1

    .line 2929
    :cond_5
    iget-object v0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    .line 2930
    iget-object p0, p0, Lcom/android/camera/CaptureUI$48;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    :cond_6
    :goto_1
    return-void
.end method
