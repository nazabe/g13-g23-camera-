.class public final Lcom/android/camera/qrcode/result/SMSResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "SMSResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x7f080298

    const v1, 0x7f08028a

    .line 31
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/SMSResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-void
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 42
    sget-object p0, Lcom/android/camera/qrcode/result/SMSResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 52
    sget-object p0, Lcom/android/camera/qrcode/result/SMSResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/qrcode/result/SMSResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayContents()Ljava/lang/CharSequence;
    .locals 4

    .line 73
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p0

    check-cast p0, Lcom/google/zxing/client/result/SMSParsedResult;

    .line 74
    invoke-virtual {p0}, Lcom/google/zxing/client/result/SMSParsedResult;->getNumbers()[Ljava/lang/String;

    move-result-object v0

    .line 75
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 76
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 77
    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/android/camera/qrcode/result/ResultHandler;->formatPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x32

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 80
    invoke-static {v1, v0}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 81
    invoke-virtual {p0}, Lcom/google/zxing/client/result/SMSParsedResult;->getSubject()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 82
    invoke-virtual {p0}, Lcom/google/zxing/client/result/SMSParsedResult;->getBody()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 83
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f12009e

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 3

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/SMSParsedResult;

    .line 58
    invoke-virtual {v0}, Lcom/google/zxing/client/result/SMSParsedResult;->getNumbers()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const v2, 0x7f08028a

    if-eq p1, v2, :cond_1

    const v2, 0x7f080298

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {v0}, Lcom/google/zxing/client/result/SMSParsedResult;->getBody()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->sendSMS(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 66
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/SMSResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->copyText(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
