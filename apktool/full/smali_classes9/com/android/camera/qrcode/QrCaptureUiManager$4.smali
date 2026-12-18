.class Lcom/android/camera/qrcode/QrCaptureUiManager$4;
.super Ljava/lang/Object;
.source "QrCaptureUiManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/QrCaptureUiManager;->handleDecodeInternally(Lcom/google/zxing/Result;Lcom/android/camera/qrcode/result/ResultHandler;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field final synthetic val$rawResult:Lcom/google/zxing/Result;

.field final synthetic val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/Result;Lcom/android/camera/qrcode/result/ResultHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 355
    iput-object p1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    iput-object p2, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$rawResult:Lcom/google/zxing/Result;

    iput-object p3, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 358
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$rawResult:Lcom/google/zxing/Result;

    invoke-virtual {v0}, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;

    move-result-object v0

    .line 359
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v1, v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$1100(Lcom/android/camera/qrcode/QrCaptureUiManager;[Lcom/google/zxing/ResultPoint;)V

    .line 361
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$300(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 362
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/result/ResultHandler;->getType()Lcom/google/zxing/client/result/ParsedResultType;

    move-result-object v0

    sget-object v1, Lcom/google/zxing/client/result/ParsedResultType;->PRODUCT:Lcom/google/zxing/client/result/ParsedResultType;

    if-ne v0, v1, :cond_0

    .line 363
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$300(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    const v1, 0x7f080199

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$300(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/ImageView;

    move-result-object v0

    const v1, 0x7f080327

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 368
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$400(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 369
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$400(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-virtual {v1}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayTitle()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 372
    :cond_2
    iget-object v0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->val$resultHandler:Lcom/android/camera/qrcode/result/ResultHandler;

    invoke-virtual {v0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object v0

    .line 373
    iget-object v1, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {v1}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$500(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 374
    iget-object p0, p0, Lcom/android/camera/qrcode/QrCaptureUiManager$4;->this$0:Lcom/android/camera/qrcode/QrCaptureUiManager;

    invoke-static {p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->access$500(Lcom/android/camera/qrcode/QrCaptureUiManager;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
