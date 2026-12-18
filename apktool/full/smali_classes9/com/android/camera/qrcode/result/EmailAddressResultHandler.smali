.class public final Lcom/android/camera/qrcode/result/EmailAddressResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "EmailAddressResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x7f08028d

    const v1, 0x7f08028a

    .line 31
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;->BUTTON_IMAGES:[I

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
    sget-object p0, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 52
    sget-object p0, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f120085

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 8

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/EmailAddressParsedResult;

    const v1, 0x7f08028a

    if-eq p1, v1, :cond_1

    const v1, 0x7f08028d

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 63
    invoke-virtual {v0}, Lcom/google/zxing/client/result/EmailAddressParsedResult;->getSubject()Ljava/lang/String;

    move-result-object v6

    .line 64
    invoke-virtual {v0}, Lcom/google/zxing/client/result/EmailAddressParsedResult;->getBody()Ljava/lang/String;

    move-result-object v7

    move-object v2, p0

    .line 60
    invoke-virtual/range {v2 .. v7}, Lcom/android/camera/qrcode/result/ResultHandler;->sendEmail([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 67
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
