.class Lcom/android/camera/CameraUI$17;
.super Ljava/lang/Object;
.source "CameraUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraUI;->updateControlPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraUI;

.field final synthetic val$slideBeans:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraUI;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 553
    iput-object p1, p0, Lcom/android/camera/CameraUI$17;->this$0:Lcom/android/camera/CameraUI;

    iput-object p2, p0, Lcom/android/camera/CameraUI$17;->val$slideBeans:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 556
    iget-object v0, p0, Lcom/android/camera/CameraUI$17;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$800(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/ControlPanel;

    move-result-object v0

    if-nez v0, :cond_0

    .line 557
    iget-object v0, p0, Lcom/android/camera/CameraUI$17;->this$0:Lcom/android/camera/CameraUI;

    new-instance v1, Lcom/android/camera/ui/ControlPanel;

    iget-object v2, p0, Lcom/android/camera/CameraUI$17;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v2}, Lcom/android/camera/CameraUI;->access$100(Lcom/android/camera/CameraUI;)Lcom/android/camera/CameraActivity;

    move-result-object v2

    iget-object p0, p0, Lcom/android/camera/CameraUI$17;->val$slideBeans:Ljava/util/List;

    invoke-direct {v1, v2, p0}, Lcom/android/camera/ui/ControlPanel;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-static {v0, v1}, Lcom/android/camera/CameraUI;->access$802(Lcom/android/camera/CameraUI;Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/ui/ControlPanel;

    goto :goto_0

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraUI$17;->this$0:Lcom/android/camera/CameraUI;

    invoke-static {v0}, Lcom/android/camera/CameraUI;->access$800(Lcom/android/camera/CameraUI;)Lcom/android/camera/ui/ControlPanel;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CameraUI$17;->val$slideBeans:Ljava/util/List;

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/ControlPanel;->updateControlPanel(Ljava/util/List;)V

    :goto_0
    return-void
.end method
