.class Lcom/android/camera/qrcode/QrCaptureUiManager$8;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->showWifiSaveDialog(Lcom/android/camera/qrcode/result/ResultHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field final synthetic val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$8;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$8;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 588
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$8;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    check-cast p1, Lcom/android/camera/qrcode/result/WifiResultHandler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/qrcode/result/WifiResultHandler;->saveWifi(Z)V

    .line 589
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$8;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissWifiSaveDialog()V

    return-void
.end method
