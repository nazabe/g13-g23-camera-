.class public final Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;
.super Ljava/lang/Object;
.source "ModelVersion.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0002\u0008\u0002\"\u0016\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "labels",
        "",
        "",
        "[Ljava/lang/String;",
        "scenerecognition-v1.00_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final labels:[Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const-string v0, "background"

    const-string v1, "barcode"

    const-string v2, "fireworks"

    const-string v3, "flower"

    const-string v4, "food"

    const-string v5, "holiday lights"

    const-string v6, "moon"

    const-string v7, "qrcode"

    const-string v8, "stage"

    const-string v9, "sunrise/sunset"

    const-string v10, "text"

    const-string v11, "sky"

    const-string v12, "greenery"

    .line 60
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    .line 47
    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->labels:[Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getLabels$p()[Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->labels:[Ljava/lang/String;

    return-object v0
.end method
