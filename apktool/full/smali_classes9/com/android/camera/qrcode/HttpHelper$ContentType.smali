.class public final enum Lcom/android/camera/qrcode/HttpHelper$ContentType;
.super Ljava/lang/Enum;
.source "HttpHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/qrcode/HttpHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ContentType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/camera/qrcode/HttpHelper$ContentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/camera/qrcode/HttpHelper$ContentType;

.field public static final enum HTML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

.field public static final enum JSON:Lcom/android/camera/qrcode/HttpHelper$ContentType;

.field public static final enum TEXT:Lcom/android/camera/qrcode/HttpHelper$ContentType;

.field public static final enum XML:Lcom/android/camera/qrcode/HttpHelper$ContentType;


# direct methods
.method private static synthetic $values()[Lcom/android/camera/qrcode/HttpHelper$ContentType;
    .locals 4

    .line 48
    sget-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->HTML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    sget-object v1, Lcom/android/camera/qrcode/HttpHelper$ContentType;->JSON:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    sget-object v2, Lcom/android/camera/qrcode/HttpHelper$ContentType;->XML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    sget-object v3, Lcom/android/camera/qrcode/HttpHelper$ContentType;->TEXT:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/camera/qrcode/HttpHelper$ContentType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 50
    new-instance v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    const-string v1, "HTML"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/HttpHelper$ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->HTML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    .line 52
    new-instance v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    const-string v1, "JSON"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/HttpHelper$ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->JSON:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    .line 54
    new-instance v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    const-string v1, "XML"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/HttpHelper$ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->XML:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    .line 56
    new-instance v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    const-string v1, "TEXT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/camera/qrcode/HttpHelper$ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->TEXT:Lcom/android/camera/qrcode/HttpHelper$ContentType;

    .line 48
    invoke-static {}, Lcom/android/camera/qrcode/HttpHelper$ContentType;->$values()[Lcom/android/camera/qrcode/HttpHelper$ContentType;

    move-result-object v0

    sput-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->$VALUES:[Lcom/android/camera/qrcode/HttpHelper$ContentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/camera/qrcode/HttpHelper$ContentType;
    .locals 1

    .line 48
    const-class v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/camera/qrcode/HttpHelper$ContentType;

    return-object p0
.end method

.method public static values()[Lcom/android/camera/qrcode/HttpHelper$ContentType;
    .locals 1

    .line 48
    sget-object v0, Lcom/android/camera/qrcode/HttpHelper$ContentType;->$VALUES:[Lcom/android/camera/qrcode/HttpHelper$ContentType;

    invoke-virtual {v0}, [Lcom/android/camera/qrcode/HttpHelper$ContentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/camera/qrcode/HttpHelper$ContentType;

    return-object v0
.end method
