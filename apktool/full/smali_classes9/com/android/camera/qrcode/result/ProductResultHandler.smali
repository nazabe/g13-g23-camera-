.class public final Lcom/android/camera/qrcode/result/ProductResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "ProductResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f08028a

    const v1, 0x7f080296

    const v2, 0x7f080295

    .line 33
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/ProductResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-void
.end method

.method private static getProductIDFromResult(Lcom/google/zxing/client/result/ParsedResult;)Ljava/lang/String;
    .locals 1

    .line 79
    instance-of v0, p0, Lcom/google/zxing/client/result/ProductParsedResult;

    if-eqz v0, :cond_0

    .line 80
    check-cast p0, Lcom/google/zxing/client/result/ProductParsedResult;

    invoke-virtual {p0}, Lcom/google/zxing/client/result/ProductParsedResult;->getNormalizedProductID()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_0
    instance-of v0, p0, Lcom/google/zxing/client/result/ExpandedProductParsedResult;

    if-eqz v0, :cond_1

    .line 83
    check-cast p0, Lcom/google/zxing/client/result/ExpandedProductParsedResult;

    invoke-virtual {p0}, Lcom/google/zxing/client/result/ExpandedProductParsedResult;->getRawText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 85
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 46
    sget-object p0, Lcom/android/camera/qrcode/result/ProductResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 56
    sget-object p0, Lcom/android/camera/qrcode/result/ProductResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 51
    sget-object p0, Lcom/android/camera/qrcode/result/ProductResultHandler;->BUTTON_IMAGES:[I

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

    .line 61
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/qrcode/result/ProductResultHandler;->getProductIDFromResult(Lcom/google/zxing/client/result/ParsedResult;)Ljava/lang/String;

    move-result-object v0

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 73
    :sswitch_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->shareText(Ljava/lang/String;)V

    goto :goto_0

    .line 65
    :sswitch_1
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->webSearch(Ljava/lang/String;)V

    goto :goto_0

    .line 69
    :sswitch_2
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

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
