.class synthetic Lcom/android/camera/qrcode/wifi/WifiConfigManager$1;
.super Ljava/lang/Object;
.source "WifiConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/qrcode/wifi/WifiConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$android$camera$qrcode$wifi$NetworkType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 90
    invoke-static {}, Lcom/android/camera/qrcode/wifi/NetworkType;->values()[Lcom/android/camera/qrcode/wifi/NetworkType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/camera/qrcode/wifi/WifiConfigManager$1;->$SwitchMap$com$android$camera$qrcode$wifi$NetworkType:[I

    :try_start_0
    sget-object v1, Lcom/android/camera/qrcode/wifi/NetworkType;->WEP:Lcom/android/camera/qrcode/wifi/NetworkType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/android/camera/qrcode/wifi/WifiConfigManager$1;->$SwitchMap$com$android$camera$qrcode$wifi$NetworkType:[I

    sget-object v1, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA:Lcom/android/camera/qrcode/wifi/NetworkType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/android/camera/qrcode/wifi/WifiConfigManager$1;->$SwitchMap$com$android$camera$qrcode$wifi$NetworkType:[I

    sget-object v1, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA2_EAP:Lcom/android/camera/qrcode/wifi/NetworkType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
