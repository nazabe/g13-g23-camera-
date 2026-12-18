.class final enum Lcom/android/camera/qrcode/wifi/NetworkType;
.super Ljava/lang/Enum;
.source "NetworkType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/qrcode/wifi/NetworkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/qrcode/wifi/NetworkType;

.field public static final enum NO_PASSWORD:Lcom/android/camera/qrcode/wifi/NetworkType;

.field public static final enum WEP:Lcom/android/camera/qrcode/wifi/NetworkType;

.field public static final enum WPA:Lcom/android/camera/qrcode/wifi/NetworkType;

.field public static final enum WPA2_EAP:Lcom/android/camera/qrcode/wifi/NetworkType;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/qrcode/wifi/NetworkType;
    .locals 4

    .line 19
    sget-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->WEP:Lcom/android/camera/qrcode/wifi/NetworkType;

    sget-object v1, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA:Lcom/android/camera/qrcode/wifi/NetworkType;

    sget-object v2, Lcom/android/camera/qrcode/wifi/NetworkType;->NO_PASSWORD:Lcom/android/camera/qrcode/wifi/NetworkType;

    sget-object v3, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA2_EAP:Lcom/android/camera/qrcode/wifi/NetworkType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/qrcode/wifi/NetworkType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lcom/android/camera/qrcode/wifi/NetworkType;

    const-string v1, "WEP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/wifi/NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->WEP:Lcom/android/camera/qrcode/wifi/NetworkType;

    .line 22
    new-instance v0, Lcom/android/camera/qrcode/wifi/NetworkType;

    const-string v1, "WPA"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/wifi/NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA:Lcom/android/camera/qrcode/wifi/NetworkType;

    .line 23
    new-instance v0, Lcom/android/camera/qrcode/wifi/NetworkType;

    const-string v1, "NO_PASSWORD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/wifi/NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->NO_PASSWORD:Lcom/android/camera/qrcode/wifi/NetworkType;

    .line 24
    new-instance v0, Lcom/android/camera/qrcode/wifi/NetworkType;

    const-string v1, "WPA2_EAP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/wifi/NetworkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA2_EAP:Lcom/android/camera/qrcode/wifi/NetworkType;

    .line 19
    invoke-static {}, Lcom/android/camera/qrcode/wifi/NetworkType;->$values()[Lcom/android/camera/qrcode/wifi/NetworkType;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->$VALUES:[Lcom/android/camera/qrcode/wifi/NetworkType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static forIntentValue(Ljava/lang/String;)Lcom/android/camera/qrcode/wifi/NetworkType;
    .locals 2

    if-nez p0, :cond_0

    .line 28
    sget-object p0, Lcom/android/camera/qrcode/wifi/NetworkType;->NO_PASSWORD:Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0

    .line 30
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "WPA2-EAP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "WPA2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "WPA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "WEP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "nopass"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 41
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    :pswitch_0
    sget-object p0, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA2_EAP:Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0

    .line 33
    :pswitch_1
    sget-object p0, Lcom/android/camera/qrcode/wifi/NetworkType;->WPA:Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0

    .line 37
    :pswitch_2
    sget-object p0, Lcom/android/camera/qrcode/wifi/NetworkType;->WEP:Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0

    .line 39
    :pswitch_3
    sget-object p0, Lcom/android/camera/qrcode/wifi/NetworkType;->NO_PASSWORD:Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3dfa56ae -> :sswitch_4
        0x14f42 -> :sswitch_3
        0x15088 -> :sswitch_2
        0x28c0aa -> :sswitch_1
        0x4739db91 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/qrcode/wifi/NetworkType;
    .locals 1

    .line 19
    const-class v0, Lcom/android/camera/qrcode/wifi/NetworkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/qrcode/wifi/NetworkType;
    .locals 1

    .line 19
    sget-object v0, Lcom/android/camera/qrcode/wifi/NetworkType;->$VALUES:[Lcom/android/camera/qrcode/wifi/NetworkType;

    invoke-virtual {v0}, [Lcom/android/camera/qrcode/wifi/NetworkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/qrcode/wifi/NetworkType;

    return-object v0
.end method
