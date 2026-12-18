.class public final Lcom/android/camera/qrcode/result/TelResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "TelResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x7f080291

    const v1, 0x7f080286

    .line 31
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/TelResultHandler;->BUTTON_IMAGES:[I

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
    sget-object p0, Lcom/android/camera/qrcode/result/TelResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 52
    sget-object p0, Lcom/android/camera/qrcode/result/TelResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/qrcode/result/TelResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayContents()Ljava/lang/CharSequence;
    .locals 2

    .line 73
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/zxing/client/result/ParsedResult;->getDisplayResult()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    const-string v1, ""

    .line 74
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-static {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->formatPhone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f12009f

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/TelParsedResult;

    const v1, 0x7f080286

    if-eq p1, v1, :cond_1

    const v1, 0x7f080291

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {v0}, Lcom/google/zxing/client/result/TelParsedResult;->getTelURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->dialPhoneFromUri(Ljava/lang/String;)V

    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {v0}, Lcom/google/zxing/client/result/TelParsedResult;->getNumber()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 65
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->addPhoneOnlyContact([Ljava/lang/String;[Ljava/lang/String;)V

    :goto_0
    return-void
.end method
