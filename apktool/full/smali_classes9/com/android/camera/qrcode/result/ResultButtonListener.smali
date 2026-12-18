.class public final Lcom/android/camera/qrcode/result/ResultButtonListener;
.super Ljava/lang/Object;
.source "ResultButtonListener.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field private final index:I

.field private final resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;


# direct methods
.method public constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/android/camera/qrcode/result/ResultHandler;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/android/camera/qrcode/result/ResultButtonListener;->index:I

    .line 36
    iput-object p2, p0, Lcom/android/camera/qrcode/result/ResultButtonListener;->resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    .line 37
    iput-object p1, p0, Lcom/android/camera/qrcode/result/ResultButtonListener;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 49
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 51
    iget-object p2, p0, Lcom/android/camera/qrcode/result/ResultButtonListener;->resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-virtual {p2, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->handleButtonPress(I)V

    .line 53
    iget-object p0, p0, Lcom/android/camera/qrcode/result/ResultButtonListener;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->dismissActionDialog()V

    :cond_0
    return-void
.end method
