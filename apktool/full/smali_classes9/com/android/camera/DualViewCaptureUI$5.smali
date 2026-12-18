.class Lcom/android/camera/DualViewCaptureUI$5;
.super Ljava/lang/Object;
.source "DualViewCaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewCaptureUI;->removePrivateUI()V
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

    .line 405
    iput-object p1, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 407
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$700(Lcom/android/camera/DualViewCaptureUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 408
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$700(Lcom/android/camera/DualViewCaptureUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 410
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 411
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 412
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 413
    iget-object v0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {v0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 414
    iget-object p0, p0, Lcom/android/camera/DualViewCaptureUI$5;->this$0:Lcom/android/camera/DualViewCaptureUI;

    invoke-static {p0}, Lcom/android/camera/DualViewCaptureUI;->access$000(Lcom/android/camera/DualViewCaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    return-void
.end method
