.class Lcom/android/camera/CaptureUI$62;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->clearFocusForExposurebar(Z)V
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

    .line 3850
    iput-object p1, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3853
    iget-object v0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isExposeBarVisiable()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3500(Lcom/android/camera/CaptureUI;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3854
    iget-object v0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3000(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/FocusIndicator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3855
    invoke-interface {v0}, Lcom/android/camera/ui/FocusIndicator;->clear()V

    .line 3856
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$3602(Lcom/android/camera/CaptureUI;Z)Z

    .line 3857
    iget-object v0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setFocusExpoViewVisible(Z)V

    .line 3858
    iget-object p0, p0, Lcom/android/camera/CaptureUI$62;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->showFocusBoxInCenter()V

    :cond_1
    return-void
.end method
