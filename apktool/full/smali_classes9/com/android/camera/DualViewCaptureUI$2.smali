.class Lcom/android/camera/DualViewCaptureUI$2;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureUI;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewCaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewCaptureUI;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 240
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_dualview_pipswap_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 241
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_dualview_layoutswap_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 242
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[DualView] swapPip = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MOTOCAM_DualViewCaptureUI"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const-string v3, "SS"

    const-string v4, "PIP"

    const/4 v5, 0x1

    if-eqz p1, :cond_2

    const-string v6, "off"

    .line 243
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1, v0, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 258
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/GLUtils/GLRenderer;->onViewSwap(Ljava/lang/String;)V

    .line 259
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 260
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setZoomPostionTopSS()V

    .line 261
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionTopSS()V

    .line 262
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto/16 :goto_2

    .line 263
    :cond_1
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 264
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto/16 :goto_2

    .line 244
    :cond_2
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v6, "on"

    invoke-virtual {p1, v0, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 245
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$100(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/DualViewCaptureModuleProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->getGLRenderer()Lcom/android/camera/GLUtils/GLRenderer;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/android/camera/GLUtils/GLRenderer;->onViewSwap(Ljava/lang/String;)V

    if-eqz v1, :cond_4

    .line 246
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 251
    :cond_3
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 252
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setZoomPostionBtmSS()V

    .line 253
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->setRulerBackgroundPostionBtmSS()V

    .line 254
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    goto :goto_2

    .line 247
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 248
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 249
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 250
    iget-object p1, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p1}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 267
    :cond_5
    :goto_2
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$2;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_grid_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/android/camera/CaptureUI;->createPreviewLine(ILjava/lang/String;)V

    return-void
.end method
