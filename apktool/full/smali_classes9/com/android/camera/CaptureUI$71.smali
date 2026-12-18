.class Lcom/android/camera/CaptureUI$71;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->resetZoomRender(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$value:F


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5648
    iput-object p1, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    iput p2, p0, Lcom/android/camera/CaptureUI$71;->val$value:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5651
    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    if-eqz v0, :cond_2

    .line 5653
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    iget v1, p0, Lcom/android/camera/CaptureUI$71;->val$value:F

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextValue(F)V

    .line 5654
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    iget v1, p0, Lcom/android/camera/CaptureUI$71;->val$value:F

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setZoomTextValue(F)V

    .line 5655
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->setRulerValue()V

    .line 5656
    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mZoomRenderer:Lcom/android/camera/ui/ZoomRenderer;

    iget v1, p0, Lcom/android/camera/CaptureUI$71;->val$value:F

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ZoomRenderer;->setZoom(F)V

    .line 5657
    iget-object v0, p0, Lcom/android/camera/CaptureUI$71;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    iget p0, p0, Lcom/android/camera/CaptureUI$71;->val$value:F

    invoke-virtual {v0, p0}, Lcom/android/camera/CaptureModule;->onZoomChanged(F)V

    :cond_2
    return-void
.end method
