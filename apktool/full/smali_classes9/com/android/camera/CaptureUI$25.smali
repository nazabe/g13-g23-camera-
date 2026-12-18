.class Lcom/android/camera/CaptureUI$25;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Lcom/android/camera/ui/OnValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->addRulerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 1355
    iput-object p1, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(F)V
    .locals 7

    .line 1360
    iget-object v0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz v0, :cond_0

    .line 1361
    invoke-virtual {v0, p1}, Lcom/android/camera/ui/ZoomRenderer;->setZoom(F)V

    .line 1363
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_moto_zoom_state_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1364
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    .line 1365
    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    .line 1366
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v1

    if-eqz v1, :cond_2

    float-to-double v1, p1

    const-wide v3, 0x3fefae147ae147aeL    # 0.99

    sub-double/2addr v1, v3

    const-wide/16 v3, 0x0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_1

    const-string v5, "zoom"

    .line 1367
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1368
    iget-object v0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v5}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    cmpg-double v1, v1, v3

    if-gez v1, :cond_2

    const-string v1, "wide"

    .line 1369
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1370
    iget-object v0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->updateZoomState(Ljava/lang/String;)V

    .line 1373
    :cond_2
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, p1}, Lcom/android/camera/CaptureUI;->setZoomTextValue(F)V

    .line 1374
    :cond_3
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, p1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextValue(F)V

    .line 1375
    :cond_4
    iget-object p0, p0, Lcom/android/camera/CaptureUI$25;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->onZoomChanged(F)V

    return-void
.end method
