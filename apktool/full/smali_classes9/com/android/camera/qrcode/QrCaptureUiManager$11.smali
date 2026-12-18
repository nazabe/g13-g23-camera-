.class Lcom/android/camera/qrcode/QrCaptureUiManager$11;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

.field final synthetic val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 638
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    iput p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 641
    iget-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-virtual {p1}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p1

    check-cast p1, Lcom/google/zxing/client/result/AddressBookParsedResult;

    .line 642
    invoke-virtual {p1}, Lcom/google/zxing/client/result/AddressBookParsedResult;->getPhoneNumbers()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 643
    array-length p2, p1

    if-lez p2, :cond_1

    .line 644
    iget p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$type:I

    if-nez p2, :cond_0

    .line 645
    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    aget-object p1, p1, p3

    invoke-virtual {p2, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->dialPhone(Ljava/lang/String;)V

    goto :goto_0

    .line 647
    :cond_0
    iget-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    aget-object p1, p1, p3

    invoke-virtual {p2}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lcom/android/camera/qrcode/result/ResultHandler;->sendSMS(Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$11;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissDialAndEmailActionDialog()V

    return-void
.end method
