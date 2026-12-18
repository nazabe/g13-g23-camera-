.class public final Lcom/android/camera/qrcode/result/URIResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "URIResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I

.field private static final SECURE_PROTOCOLS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "otpauth:"

    .line 36
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/URIResultHandler;->SECURE_PROTOCOLS:[Ljava/lang/String;

    const v0, 0x7f08028a

    const v1, 0x7f080296

    const v2, 0x7f080288

    .line 40
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/URIResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-void
.end method


# virtual methods
.method public areContentsSecure()Z
    .locals 5

    .line 97
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p0

    check-cast p0, Lcom/google/zxing/client/result/URIParsedResult;

    .line 98
    invoke-virtual {p0}, Lcom/google/zxing/client/result/URIParsedResult;->getURI()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 99
    sget-object v0, Lcom/android/camera/qrcode/result/URIResultHandler;->SECURE_PROTOCOLS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 100
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public getButtonCount()I
    .locals 0

    .line 55
    sget-object p0, Lcom/android/camera/qrcode/result/URIResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 65
    sget-object p0, Lcom/android/camera/qrcode/result/URIResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 60
    sget-object p0, Lcom/android/camera/qrcode/result/URIResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDefaultButtonID()Ljava/lang/Integer;
    .locals 0

    const/4 p0, 0x0

    .line 70
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f1200a2

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 2

    .line 75
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/URIParsedResult;

    .line 76
    invoke-virtual {v0}, Lcom/google/zxing/client/result/URIParsedResult;->getURI()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f080288

    if-eq p1, v1, :cond_2

    const v0, 0x7f08028a

    if-eq p1, v0, :cond_1

    const v0, 0x7f080296

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->shareText(Ljava/lang/String;)V

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 79
    :cond_2
    invoke-virtual {p0, v0}, Lcom/android/camera/qrcode/result/ResultHandler;->openURL(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
