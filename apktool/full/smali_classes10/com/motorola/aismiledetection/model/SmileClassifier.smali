.class public Lcom/motorola/aismiledetection/model/SmileClassifier;
.super Lcom/motorola/aismiledetection/runtime/domain/AIModel;
.source "SmileClassifier.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/motorola/aismiledetection/runtime/domain/AIModel<",
        "[F",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010$\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u0010\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0015\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0002H\u0016\u00a2\u0006\u0002\u0010\u000cJ!\u0010\r\u001a\u00020\u00032\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00020\u000fH\u0014\u00a2\u0006\u0002\u0010\u0010J\u001e\u0010\u0011\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u000f2\u0006\u0010\u000b\u001a\u00020\u0002H\u0014J\u0006\u0010\u0012\u001a\u00020\u0013J\u0010\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u0002H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/model/SmileClassifier;",
        "Lcom/motorola/aismiledetection/runtime/domain/AIModel;",
        "",
        "",
        "application",
        "Landroid/app/Application;",
        "(Landroid/app/Application;)V",
        "inputName",
        "",
        "outputName",
        "applyPrediction",
        "input",
        "([F)Ljava/lang/Float;",
        "postProcess",
        "outputMap",
        "",
        "(Ljava/util/Map;)Ljava/lang/Float;",
        "preProcess",
        "releaseResources",
        "",
        "scaleFloatArray",
        "array",
        "aismiledetection_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final inputName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final outputName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0, p1}, Lcom/motorola/aismiledetection/runtime/domain/AIModel;-><init>(Landroid/app/Application;)V

    const-string p1, "face_img:0"

    .line 10
    iput-object p1, p0, Lcom/motorola/aismiledetection/model/SmileClassifier;->inputName:Ljava/lang/String;

    const-string p1, "activation/Sigmoid:0"

    .line 11
    iput-object p1, p0, Lcom/motorola/aismiledetection/model/SmileClassifier;->outputName:Ljava/lang/String;

    return-void
.end method

.method private final scaleFloatArray([F)[F
    .locals 5

    .line 36
    array-length p0, p1

    new-array p0, p0, [F

    .line 37
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v2, v4

    .line 38
    aput v2, p0, v1

    move v1, v3

    goto :goto_0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public applyPrediction([F)Ljava/lang/Float;
    .locals 1
    .param p1    # [F
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->preProcess([F)Ljava/util/Map;

    move-result-object p1

    .line 20
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->execute(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 21
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->postProcess(Ljava/util/Map;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic applyPrediction(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7
    check-cast p1, [F

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->applyPrediction([F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method protected postProcess(Ljava/util/Map;)Ljava/lang/Float;
    .locals 1
    .param p1    # Ljava/util/Map;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;)",
            "Ljava/lang/Float;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "outputMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iget-object p0, p0, Lcom/motorola/aismiledetection/model/SmileClassifier;->outputName:Ljava/lang/String;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p0, [F

    .line 26
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Model"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 28
    aget p0, p0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic postProcess(Ljava/util/Map;)Ljava/lang/Object;
    .locals 0

    .line 7
    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->postProcess(Ljava/util/Map;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic preProcess(Ljava/lang/Object;)Ljava/util/Map;
    .locals 0

    .line 7
    check-cast p1, [F

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->preProcess([F)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method protected preProcess([F)Ljava/util/Map;
    .locals 1
    .param p1    # [F
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->scaleFloatArray([F)[F

    move-result-object p1

    .line 15
    iget-object p0, p0, Lcom/motorola/aismiledetection/model/SmileClassifier;->inputName:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final releaseResources()Z
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->release()Z

    move-result p0

    return p0
.end method
