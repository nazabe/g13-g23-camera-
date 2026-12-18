.class final enum Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;
.super Ljava/lang/Enum;
.source "BitmapPreprocessor.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RGB"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0082\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;",
        "",
        "(Ljava/lang/String;I)V",
        "RED",
        "GREEN",
        "BLUE",
        "scenerecognition-v1.00_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

.field public static final enum BLUE:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

.field public static final enum GREEN:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

.field public static final enum RED:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;


# direct methods
.method private static final synthetic $values()[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;
    .locals 3

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->RED:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    sget-object v1, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->GREEN:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    sget-object v2, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->BLUE:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    filled-new-array {v0, v1, v2}, [Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 52
    new-instance v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    const-string v1, "RED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->RED:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    .line 53
    new-instance v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    const-string v1, "GREEN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->GREEN:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    .line 54
    new-instance v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    const-string v1, "BLUE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->BLUE:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-static {}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->$values()[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    move-result-object v0

    sput-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->$VALUES:[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;
    .locals 1

    .line 0
    const-class v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    return-object p0
.end method

.method public static values()[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;
    .locals 1

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;->$VALUES:[Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor$Companion$RGB;

    return-object v0
.end method
