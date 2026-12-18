.class Lcom/android/camera/qrcode/QrCaptureUiManager$12;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->showDialAndEmailActionDialog(Lcom/android/camera/qrcode/result/ResultHandler;I)V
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

    .line 655
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$12;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "OnDismissListener"

    .line 658
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$12;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1802(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/widget/BottomPopupDialog;)Lcom/android/camera/qrcode/widget/BottomPopupDialog;

    .line 661
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$12;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->restartPreviewAfterDelay(J)V

    return-void
.end method
