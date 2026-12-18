.class public final Lcom/android/camera/qrcode/result/TextResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "TextResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x7f08028a

    .line 32
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/TextResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-void
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->hasCustomProductSearch()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/android/camera/qrcode/result/TextResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/android/camera/qrcode/result/TextResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 52
    sget-object p0, Lcom/android/camera/qrcode/result/TextResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/qrcode/result/TextResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f1200a1

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/zxing/client/result/ParsedResult;->getDisplayResult()Ljava/lang/String;

    const v0, 0x7f08028a

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
