.class public final Lcom/android/camera/qrcode/result/ResultHandlerFactory;
.super Ljava/lang/Object;
.source "ResultHandlerFactory.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeResultHandler(Lcom/android/camera/CameraActivity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/Result;)Lcom/android/camera/qrcode/result/ResultHandler;
    .locals 3

    .line 36
    invoke-static {p2}, Lcom/android/camera/qrcode/result/ResultHandlerFactory;->parseResult(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    .line 37
    sget-object v1, Lcom/android/camera/qrcode/result/ResultHandlerFactory$1;->$SwitchMap$com$google$zxing$client$result$ParsedResultType:[I

    invoke-virtual {v0}, Lcom/google/zxing/client/result/ParsedResult;->getType()Lcom/google/zxing/client/result/ParsedResultType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 59
    new-instance p1, Lcom/android/camera/qrcode/result/TextResultHandler;

    invoke-direct {p1, p0, v0, p2}, Lcom/android/camera/qrcode/result/TextResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-object p1

    .line 57
    :pswitch_0
    new-instance p1, Lcom/android/camera/qrcode/result/ISBNResultHandler;

    invoke-direct {p1, p0, v0, p2}, Lcom/android/camera/qrcode/result/ISBNResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-object p1

    .line 55
    :pswitch_1
    new-instance p1, Lcom/android/camera/qrcode/result/CalendarResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/CalendarResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 53
    :pswitch_2
    new-instance p1, Lcom/android/camera/qrcode/result/SMSResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/SMSResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 51
    :pswitch_3
    new-instance p1, Lcom/android/camera/qrcode/result/TelResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/TelResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 49
    :pswitch_4
    new-instance p1, Lcom/android/camera/qrcode/result/GeoResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/GeoResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 47
    :pswitch_5
    new-instance p2, Lcom/android/camera/qrcode/result/WifiResultHandler;

    invoke-direct {p2, p0, p1, v0}, Lcom/android/camera/qrcode/result/WifiResultHandler;-><init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p2

    .line 45
    :pswitch_6
    new-instance p1, Lcom/android/camera/qrcode/result/URIResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/URIResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 43
    :pswitch_7
    new-instance p1, Lcom/android/camera/qrcode/result/ProductResultHandler;

    invoke-direct {p1, p0, v0, p2}, Lcom/android/camera/qrcode/result/ProductResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;Lcom/google/zxing/Result;)V

    return-object p1

    .line 41
    :pswitch_8
    new-instance p1, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;

    invoke-direct {p1, p0, v0}, Lcom/android/camera/qrcode/result/EmailAddressResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p1

    .line 39
    :pswitch_9
    new-instance p2, Lcom/android/camera/qrcode/result/AddressBookResultHandler;

    invoke-direct {p2, p0, p1, v0}, Lcom/android/camera/qrcode/result/AddressBookResultHandler;-><init>(Landroid/app/Activity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/client/result/ParsedResult;)V

    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseResult(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
    .locals 0

    .line 64
    invoke-static {p0}, Lcom/google/zxing/client/result/ResultParser;->parseResult(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p0

    return-object p0
.end method
