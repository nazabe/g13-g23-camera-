.class Lcom/android/camera/CaptureUI$44;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->stopTimeLapsButtonAnim()V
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

    .line 2605
    iput-object p1, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2608
    iget-object v0, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ShutterButton;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v1}, Lcom/android/camera/CaptureUI;->isFrontSoftLight()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0800bf

    goto :goto_0

    :cond_0
    const v1, 0x7f0800be

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 2610
    iget-object v0, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$2400(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/TimeLapsButtonView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/TimeLapsButtonView;->stopAnim()V

    .line 2611
    iget-object v0, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->showUIAfterTimelapsButtonsAnim()V

    .line 2612
    iget-object p0, p0, Lcom/android/camera/CaptureUI$44;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideToast()V

    return-void
.end method
