.class public final Lcom/motorola/aismiledetection/SmileDetector;
.super Ljava/lang/Object;
.source "SmileDetector.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u000e\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J\u0006\u0010\u0015\u001a\u00020\u0012R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u0008X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\n\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/SmileDetector;",
        "",
        "application",
        "Landroid/app/Application;",
        "(Landroid/app/Application;)V",
        "classifier",
        "Lcom/motorola/aismiledetection/model/SmileClassifier;",
        "inputHeight",
        "",
        "getInputHeight",
        "()I",
        "inputWidth",
        "getInputWidth",
        "classify",
        "",
        "image",
        "",
        "load",
        "",
        "runtime",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "release",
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
.field private final application:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final classifier:Lcom/motorola/aismiledetection/model/SmileClassifier;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final inputHeight:I

.field private final inputWidth:I


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/aismiledetection/SmileDetector;->application:Landroid/app/Application;

    .line 8
    new-instance v0, Lcom/motorola/aismiledetection/model/SmileClassifier;

    invoke-direct {v0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;-><init>(Landroid/app/Application;)V

    iput-object v0, p0, Lcom/motorola/aismiledetection/SmileDetector;->classifier:Lcom/motorola/aismiledetection/model/SmileClassifier;

    const/16 p1, 0x40

    .line 10
    iput p1, p0, Lcom/motorola/aismiledetection/SmileDetector;->inputHeight:I

    .line 11
    iput p1, p0, Lcom/motorola/aismiledetection/SmileDetector;->inputWidth:I

    return-void
.end method


# virtual methods
.method public final classify([F)F
    .locals 1
    .param p1    # [F
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "image"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iget-object p0, p0, Lcom/motorola/aismiledetection/SmileDetector;->classifier:Lcom/motorola/aismiledetection/model/SmileClassifier;

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/model/SmileClassifier;->applyPrediction([F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public final getInputHeight()I
    .locals 0

    .line 10
    iget p0, p0, Lcom/motorola/aismiledetection/SmileDetector;->inputHeight:I

    return p0
.end method

.method public final getInputWidth()I
    .locals 0

    .line 11
    iget p0, p0, Lcom/motorola/aismiledetection/SmileDetector;->inputWidth:I

    return p0
.end method

.method public final load(Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z
    .locals 2
    .param p1    # Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "runtime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    iget-object v0, p0, Lcom/motorola/aismiledetection/SmileDetector;->classifier:Lcom/motorola/aismiledetection/model/SmileClassifier;

    .line 19
    iget-object p0, p0, Lcom/motorola/aismiledetection/SmileDetector;->application:Landroid/app/Application;

    sget v1, Lcom/motorola/aismiledetection/R$string;->model_name:I

    invoke-virtual {p0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "application.getString(R.string.model_name)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0, p0, p1}, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->load(Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z

    move-result p0

    return p0
.end method

.method public final release()Z
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/motorola/aismiledetection/SmileDetector;->classifier:Lcom/motorola/aismiledetection/model/SmileClassifier;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/model/SmileClassifier;->releaseResources()Z

    move-result p0

    return p0
.end method
