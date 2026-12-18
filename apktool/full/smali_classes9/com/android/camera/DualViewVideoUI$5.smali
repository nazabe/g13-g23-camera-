.class Lcom/android/camera/DualViewVideoUI$5;
.super Ljava/lang/Object;
.source "DualViewVideoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/DualViewVideoUI;->removePrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/DualViewVideoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/DualViewVideoUI;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 417
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$700(Lcom/android/camera/DualViewVideoUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$700(Lcom/android/camera/DualViewVideoUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 420
    :cond_0
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-virtual {v0}, Lcom/android/camera/DualViewVideoUI;->uninitVideoShutterButton()V

    .line 421
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setSwitcherImageVisible(Z)V

    .line 422
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 423
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initQucikZoomPosition()V

    .line 424
    iget-object v0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {v0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 425
    iget-object p0, p0, Lcom/android/camera/DualViewVideoUI$5;->this$0:Lcom/android/camera/DualViewVideoUI;

    invoke-static {p0}, Lcom/android/camera/DualViewVideoUI;->access$000(Lcom/android/camera/DualViewVideoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    return-void
.end method
