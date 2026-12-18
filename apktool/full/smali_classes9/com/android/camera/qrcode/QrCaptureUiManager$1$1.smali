.class Lcom/android/camera/qrcode/QrCaptureUiManager$1$1;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/qrcode/QrCaptureUiManager$1;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager$1;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1$1;->this$1:Lcom/android/camera/qrcode/QrCaptureUiManager$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd()V
    .locals 2

    const-string v0, "QrCaptureUiManager"

    const-string v1, "onAnimationEnd"

    .line 142
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1$1;->this$1:Lcom/android/camera/qrcode/QrCaptureUiManager$1;

    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$1;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->showBarcodeResultView()V

    return-void
.end method
