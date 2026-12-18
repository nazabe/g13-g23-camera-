.class Lcom/android/camera/qrcode/QrCaptureUiManager$9;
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


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$9;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 595
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$9;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissWifiSaveDialog()V

    return-void
.end method
