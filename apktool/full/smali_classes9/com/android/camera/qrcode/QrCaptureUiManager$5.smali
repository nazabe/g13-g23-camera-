.class Lcom/android/camera/qrcode/QrCaptureUiManager$5;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->setBarcodeResultViewVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 429
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    iput-boolean p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 432
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "QrCaptureUiManager"

    const-string v0, "resultView is null now"

    .line 433
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 436
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->val$visible:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 437
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1200(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/view/ViewGroup;)V

    .line 438
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1300(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    .line 439
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 440
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$600(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 441
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClickable(Z)V

    .line 442
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$100(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->stopAnimation()V

    .line 443
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$100(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 445
    :cond_1
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1400(Lcom/android/camera/qrcode/QrCaptureUiManager;Landroid/view/ViewGroup;)V

    .line 446
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 447
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1500(Lcom/android/camera/qrcode/QrCaptureUiManager;)V

    .line 448
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->bringToFront()V

    .line 449
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$5;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$200(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClickable(Z)V

    :goto_0
    return-void
.end method
