.class Lcom/android/camera/ui/ControlPanel$5;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ControlPanel;->onSlideViewButtonClick()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 474
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 477
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$300(Lcom/android/camera/ui/ControlPanel;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 478
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$400(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/ui/ControlPanel;->access$500(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V

    .line 479
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CaptureUI;->setControlPanelToggleButtonPosition(ZZ)V

    .line 480
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$600(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 481
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$600(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageButton;->bringToFront()V

    .line 482
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0, v1}, Lcom/android/camera/ui/ControlPanel;->access$002(Lcom/android/camera/ui/ControlPanel;Z)Z

    .line 483
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$800(Lcom/android/camera/ui/ControlPanel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v2}, Lcom/android/camera/ui/ControlPanel;->access$700(Lcom/android/camera/ui/ControlPanel;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 485
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$400(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/ui/ControlPanel;->access$900(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;)V

    .line 486
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Lcom/android/camera/CaptureUI;->setControlPanelToggleButtonPosition(ZZ)V

    .line 487
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$600(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/ImageButton;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 488
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$800(Lcom/android/camera/ui/ControlPanel;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v2}, Lcom/android/camera/ui/ControlPanel;->access$700(Lcom/android/camera/ui/ControlPanel;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x320

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 490
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$300(Lcom/android/camera/ui/ControlPanel;)Z

    move-result v2

    xor-int/2addr v2, v1

    invoke-static {v0, v2}, Lcom/android/camera/ui/ControlPanel;->access$302(Lcom/android/camera/ui/ControlPanel;Z)Z

    .line 491
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$5;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p0}, Lcom/android/camera/ui/ControlPanel;->access$300(Lcom/android/camera/ui/ControlPanel;)Z

    move-result p0

    xor-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lcom/android/camera/CaptureUI;->changeButtonsForControlPanel(Z)V

    return-void
.end method
