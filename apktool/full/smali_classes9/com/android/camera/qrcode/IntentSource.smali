.class final enum Lcom/android/camera/qrcode/IntentSource;
.super Ljava/lang/Enum;
.source "IntentSource.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/qrcode/IntentSource;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/qrcode/IntentSource;

.field public static final enum NATIVE_APP_INTENT:Lcom/android/camera/qrcode/IntentSource;

.field public static final enum NONE:Lcom/android/camera/qrcode/IntentSource;

.field public static final enum PRODUCT_SEARCH_LINK:Lcom/android/camera/qrcode/IntentSource;

.field public static final enum ZXING_LINK:Lcom/android/camera/qrcode/IntentSource;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/qrcode/IntentSource;
    .locals 4

    .line 19
    sget-object v0, Lcom/android/camera/qrcode/IntentSource;->NATIVE_APP_INTENT:Lcom/android/camera/qrcode/IntentSource;

    sget-object v1, Lcom/android/camera/qrcode/IntentSource;->PRODUCT_SEARCH_LINK:Lcom/android/camera/qrcode/IntentSource;

    sget-object v2, Lcom/android/camera/qrcode/IntentSource;->ZXING_LINK:Lcom/android/camera/qrcode/IntentSource;

    sget-object v3, Lcom/android/camera/qrcode/IntentSource;->NONE:Lcom/android/camera/qrcode/IntentSource;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/qrcode/IntentSource;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lcom/android/camera/qrcode/IntentSource;

    const-string v1, "NATIVE_APP_INTENT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/IntentSource;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/IntentSource;->NATIVE_APP_INTENT:Lcom/android/camera/qrcode/IntentSource;

    .line 22
    new-instance v0, Lcom/android/camera/qrcode/IntentSource;

    const-string v1, "PRODUCT_SEARCH_LINK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/IntentSource;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/IntentSource;->PRODUCT_SEARCH_LINK:Lcom/android/camera/qrcode/IntentSource;

    .line 23
    new-instance v0, Lcom/android/camera/qrcode/IntentSource;

    const-string v1, "ZXING_LINK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/IntentSource;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/IntentSource;->ZXING_LINK:Lcom/android/camera/qrcode/IntentSource;

    .line 24
    new-instance v0, Lcom/android/camera/qrcode/IntentSource;

    const-string v1, "NONE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/IntentSource;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/IntentSource;->NONE:Lcom/android/camera/qrcode/IntentSource;

    .line 19
    invoke-static {}, Lcom/android/camera/qrcode/IntentSource;->$values()[Lcom/android/camera/qrcode/IntentSource;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/IntentSource;->$VALUES:[Lcom/android/camera/qrcode/IntentSource;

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

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/qrcode/IntentSource;
    .locals 1

    .line 19
    const-class v0, Lcom/android/camera/qrcode/IntentSource;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/qrcode/IntentSource;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/qrcode/IntentSource;
    .locals 1

    .line 19
    sget-object v0, Lcom/android/camera/qrcode/IntentSource;->$VALUES:[Lcom/android/camera/qrcode/IntentSource;

    invoke-virtual {v0}, [Lcom/android/camera/qrcode/IntentSource;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/qrcode/IntentSource;

    return-object v0
.end method
