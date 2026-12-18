.class Lcom/android/camera/CaptureUI$68$1;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI$68;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureUI$68;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI$68;)V
    .locals 0

    .line 4870
    iput-object p1, p0, Lcom/android/camera/CaptureUI$68$1;->this$1:Lcom/android/camera/CaptureUI$68;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4873
    iget-object v0, p0, Lcom/android/camera/CaptureUI$68$1;->this$1:Lcom/android/camera/CaptureUI$68;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3000(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FocusIndicator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4874
    invoke-interface {v0}, Lcom/android/camera/ui/FocusIndicator;->clear()V

    .line 4875
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$68$1;->this$1:Lcom/android/camera/CaptureUI$68;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$3602(Lcom/android/camera/CaptureUI;Z)Z

    .line 4876
    iget-object p0, p0, Lcom/android/camera/CaptureUI$68$1;->this$1:Lcom/android/camera/CaptureUI$68;

    iget-object p0, p0, Lcom/android/camera/CaptureUI$68;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    return-void
.end method
