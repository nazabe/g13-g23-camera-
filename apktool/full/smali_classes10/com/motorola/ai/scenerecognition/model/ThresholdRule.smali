.class public final enum Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
.super Ljava/lang/Enum;
.source "ThresholdRule.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0080\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "",
        "(Ljava/lang/String;I)V",
        "BACKGROUND",
        "VALID_CLASSES",
        "VALID_PLUS_BACKGROUND",
        "ARGMAX",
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
.field private static final synthetic $VALUES:[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

.field public static final enum ARGMAX:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

.field public static final enum BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

.field public static final enum VALID_CLASSES:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

.field public static final enum VALID_PLUS_BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;


# direct methods
.method private static final synthetic $values()[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .locals 4

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    sget-object v1, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->VALID_CLASSES:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    sget-object v2, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->VALID_PLUS_BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    sget-object v3, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->ARGMAX:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    filled-new-array {v0, v1, v2, v3}, [Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 15
    new-instance v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    const-string v1, "BACKGROUND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 19
    new-instance v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    const-string v1, "VALID_CLASSES"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->VALID_CLASSES:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 22
    new-instance v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    const-string v1, "VALID_PLUS_BACKGROUND"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->VALID_PLUS_BACKGROUND:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 25
    new-instance v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    const-string v1, "ARGMAX"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->ARGMAX:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->$values()[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    move-result-object v0

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->$VALUES:[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .locals 1

    .line 0
    const-class v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    return-object p0
.end method

.method public static values()[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .locals 1

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->$VALUES:[Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    return-object v0
.end method
