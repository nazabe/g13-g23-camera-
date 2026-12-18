.class Lcom/android/camera/qrcode/QrCaptureUiManager$2;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 168
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->hideBarcodeResultView()V

    .line 169
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$900(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/result/ResultHandler;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 170
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$900(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/result/ResultHandler;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$900(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/result/ResultHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getButtonImages()[I

    move-result-object p0

    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-virtual {p1, p0}, Lcom/android/camera/qrcode/result/ResultHandler;->handleButtonPress(I)V

    return-void

    .line 174
    :cond_0
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1000(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/QrCaptureUiHandler;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 175
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$2;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1000(Lcom/android/camera/qrcode/QrCaptureUiManager;)Lcom/android/camera/qrcode/QrCaptureUiHandler;

    move-result-object p0

    const p1, 0x7f090174

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    return-void
.end method
