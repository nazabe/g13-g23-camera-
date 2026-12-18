.class public final Lcom/android/camera/qrcode/result/WifiResultHandler;
.super Lcom/android/camera/qrcode/result/ResultHandler;
.source "WifiResultHandler.java"


# static fields
.field private static final BUTTON_IMAGES:[I

.field private static final TAG:Ljava/lang/String; = "WifiResultHandler"


# instance fields
.field private captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

.field private final parent:Lcom/android/camera/CameraActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x7f08028a

    const v1, 0x7f080296

    const v2, 0x7f08029b

    .line 57
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/result/WifiResultHandler;->BUTTON_IMAGES:[I

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/qrcode/QrCaptureUiManager;Lcom/google/zxing/client/result/ParsedResult;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p3}, Lcom/android/camera/qrcode/result/ResultHandler;-><init>(Landroid/app/Activity;Lcom/google/zxing/client/result/ParsedResult;)V

    .line 65
    iput-object p1, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    .line 66
    iput-object p2, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    return-void
.end method


# virtual methods
.method public getButtonCount()I
    .locals 0

    .line 72
    sget-object p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->BUTTON_IMAGES:[I

    array-length p0, p0

    return p0
.end method

.method public getButtonImages()[I
    .locals 0

    .line 82
    sget-object p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->BUTTON_IMAGES:[I

    return-object p0
.end method

.method public getButtonText(I)I
    .locals 0

    .line 0
    const p0, 0x7f1200a3

    return p0
.end method

.method public getDisplayContents()Ljava/lang/CharSequence;
    .locals 8

    .line 130
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/WifiParsedResult;

    .line 132
    invoke-virtual {v0}, Lcom/google/zxing/client/result/WifiParsedResult;->getSsid()Ljava/lang/String;

    move-result-object v1

    .line 133
    invoke-virtual {v0}, Lcom/google/zxing/client/result/WifiParsedResult;->getPassword()Ljava/lang/String;

    move-result-object v2

    .line 134
    invoke-virtual {v0}, Lcom/google/zxing/client/result/WifiParsedResult;->getNetworkEncryption()Ljava/lang/String;

    move-result-object v3

    .line 135
    invoke-virtual {v0}, Lcom/google/zxing/client/result/WifiParsedResult;->isHidden()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v4, 0x7f120095

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v4, 0x7f120094

    :goto_0
    invoke-virtual {v0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 137
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v6, 0x7f120098

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v7, 0x7f120093

    .line 138
    invoke-virtual {v6, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v6, 0x7f120097

    .line 139
    invoke-virtual {v0, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->parent:Lcom/android/camera/CameraActivity;

    const v0, 0x7f120096

    .line 140
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayTitle()I
    .locals 0

    .line 0
    const p0, 0x7f1200a3

    return p0
.end method

.method public handleButtonPress(I)V
    .locals 2

    const v0, 0x7f08029b

    if-ne p1, v0, :cond_2

    .line 88
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object p1

    check-cast p1, Lcom/google/zxing/client/result/WifiParsedResult;

    .line 89
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    .line 91
    sget-object p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->TAG:Ljava/lang/String;

    const-string p1, "No WifiManager available from device"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 94
    :cond_0
    invoke-static {v0, p1}, Lcom/android/camera/qrcode/wifi/WifiConfigManager;->isNetworkSaved(Landroid/net/wifi/WifiManager;Lcom/google/zxing/client/result/WifiParsedResult;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 95
    iget-object p1, p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->captureUI:Lcom/android/camera/qrcode/QrCaptureUiManager;

    if-eqz p1, :cond_4

    .line 96
    invoke-virtual {p1, p0}, Lcom/android/camera/qrcode/QrCaptureUiManager;->showWifiSaveDialog(Lcom/android/camera/qrcode/result/ResultHandler;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 99
    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/WifiResultHandler;->saveWifi(Z)V

    goto :goto_0

    :cond_2
    const v0, 0x7f08028a

    if-ne p1, v0, :cond_3

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/WifiResultHandler;->getDisplayContents()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/qrcode/result/ResultHandler;->setClipboard(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    const v0, 0x7f080296

    if-ne p1, v0, :cond_4

    .line 104
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->shareWifi()V

    :cond_4
    :goto_0
    return-void
.end method

.method public saveWifi(Z)V
    .locals 4

    .line 109
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getResult()Lcom/google/zxing/client/result/ParsedResult;

    move-result-object v0

    check-cast v0, Lcom/google/zxing/client/result/WifiParsedResult;

    .line 110
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    if-nez v1, :cond_0

    .line 112
    sget-object p0, Lcom/android/camera/qrcode/result/WifiResultHandler;->TAG:Ljava/lang/String;

    const-string p1, "No WifiManager available from device"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 115
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/qrcode/result/ResultHandler;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 116
    new-instance v3, Lcom/android/camera/qrcode/result/WifiResultHandler$1;

    invoke-direct {v3, p0, p1, v2}, Lcom/android/camera/qrcode/result/WifiResultHandler$1;-><init>(Lcom/android/camera/qrcode/result/WifiResultHandler;ZLandroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 124
    new-instance p0, Lcom/android/camera/qrcode/wifi/WifiConfigManager;

    invoke-direct {p0, v1}, Lcom/android/camera/qrcode/wifi/WifiConfigManager;-><init>(Landroid/net/wifi/WifiManager;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    filled-new-array {v0}, [Lcom/google/zxing/client/result/WifiParsedResult;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
