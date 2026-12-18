.class Lcom/android/camera/CaptureUI$ZoomChangeListener;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Lcom/android/camera/ui/ZoomRenderer$OnZoomChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method private constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 4462
    iput-object p1, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/CaptureUI;Lcom/android/camera/CaptureUI$1;)V
    .locals 0

    .line 4462
    invoke-direct {p0, p1}, Lcom/android/camera/CaptureUI$ZoomChangeListener;-><init>(Lcom/android/camera/CaptureUI;)V

    return-void
.end method


# virtual methods
.method public onZoomEnd()V
    .locals 2

    const-string v0, "CAM_CaptureUI"

    const-string v1, "hsh onZoomEnd "

    .line 4485
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4486
    iget-object v0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$5502(Lcom/android/camera/CaptureUI;Z)Z

    .line 4487
    iget-object p0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p0, p0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz p0, :cond_0

    .line 4488
    invoke-virtual {p0, v1}, Lcom/android/camera/ui/PieRenderer;->setBlockFocus(Z)V

    :cond_0
    return-void
.end method

.method public onZoomStart()V
    .locals 3

    .line 4470
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hsh onZoomStart  mZoomRenderer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v1, v1, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " zoomMax = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v1}, Lcom/android/camera/CaptureUI;->access$5400(Lcom/android/camera/CaptureUI;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4471
    iget-object v0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$5502(Lcom/android/camera/CaptureUI;Z)Z

    .line 4472
    iget-object v0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    if-eqz v0, :cond_0

    .line 4473
    invoke-virtual {v0, v1}, Lcom/android/camera/ui/PieRenderer;->setBlockFocus(Z)V

    .line 4474
    iget-object v0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 4475
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_ruler_view_key"

    const-string v2, "off"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 4476
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_quick_zoom_key"

    const-string v2, "on"

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 4478
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, p0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz v0, :cond_1

    .line 4479
    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$5400(Lcom/android/camera/CaptureUI;)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/ZoomRenderer;->setZoomMax(F)V

    :cond_1
    return-void
.end method

.method public onZoomValueChanged(F)V
    .locals 0

    .line 4465
    iget-object p0, p0, Lcom/android/camera/CaptureUI$ZoomChangeListener;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureModule;->onZoomChanged(F)V

    return-void
.end method

.method public onZoomValueChanged(I)V
    .locals 0

    .line 0
    return-void
.end method
