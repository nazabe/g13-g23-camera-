.class public final Lcom/android/camera/qrcode/result/ISBNResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "ISBNResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f08028a

    const v1, 0x7f080296

    const v2, 0x7f080295

    .line 32
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ISBNResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-void
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 45
    sget-object p0, Lcom/android/camera/qrcode/result/ISBNResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 55
    sget-object p0, Lcom/android/camera/qrcode/result/ISBNResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 50
    sget-object p0, Lcom/android/camera/qrcode/result/ISBNResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f1200a0

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/ISBNParsedResult;

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 72
    :sswitch_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->shareText(Ljava/lang/String;)V

    goto :goto_0

    .line 64
    :sswitch_1
    invoke-virtual {v0}, Lcom/google/zxing/client/result/ISBNParsedResult;->getISBN()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->webSearch(Ljava/lang/String;)V

    goto :goto_0

    .line 68
    :sswitch_2
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f08028a -> :sswitch_2
        0x7f080295 -> :sswitch_1
        0x7f080296 -> :sswitch_0
    .end sparse-switch
.end method
