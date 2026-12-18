.class public final Lcom/android/camera/qrcode/result/GeoResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "GeoResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x7f080290

    const v1, 0x7f08028e

    .line 31
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/GeoResultHandler;->BUTTON_IMAGES:[I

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
    sget-object p0, Lcom/android/camera/qrcode/result/GeoResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 52
    sget-object p0, Lcom/android/camera/qrcode/result/GeoResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 47
    sget-object p0, Lcom/android/camera/qrcode/result/GeoResultHandler;->BUTTON_IMAGES:[I

    aget p0, p0, p1

    return p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f12009c

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 5

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/GeoParsedResult;

    const v1, 0x7f08028e

    if-eq p1, v1, :cond_1

    const v1, 0x7f080290

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {v0}, Lcom/google/zxing/client/result/GeoParsedResult;->getGeoURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->openMap(Ljava/lang/String;)V

    goto :goto_0

    .line 63
    :cond_1
    invoke-virtual {v0}, Lcom/google/zxing/client/result/GeoParsedResult;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0}, Lcom/google/zxing/client/result/GeoParsedResult;->getLongitude()D

    move-result-wide v3

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/android/camera/qrcode/result/ResultHandler;->getDirections(DD)V

    :goto_0
    return-void
.end method
