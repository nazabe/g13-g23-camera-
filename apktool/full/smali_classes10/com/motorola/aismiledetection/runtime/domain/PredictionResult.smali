.class public final Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;
.super Ljava/lang/Object;
.source "PredictionResult.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;",
        "",
        "prediction",
        "Landroid/graphics/Bitmap;",
        "time",
        "",
        "confidence",
        "",
        "(Landroid/graphics/Bitmap;JF)V",
        "getConfidence",
        "()F",
        "getPrediction",
        "()Landroid/graphics/Bitmap;",
        "getTime",
        "()J",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final confidence:F

.field private final prediction:Landroid/graphics/Bitmap;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final time:J


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;JF)V
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "prediction"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    .line 22
    iput-wide p2, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    .line 23
    iput p4, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    return-void
.end method

.method public synthetic constructor <init>(Landroid/graphics/Bitmap;JFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const-wide/16 p2, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 20
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;-><init>(Landroid/graphics/Bitmap;JF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;Landroid/graphics/Bitmap;JFILjava/lang/Object;)Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;
    .locals 0

    .line 0
    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-wide p2, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget p4, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->copy(Landroid/graphics/Bitmap;JF)Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 0
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    .line 0
    iget-wide v0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    return-wide v0
.end method

.method public final component3()F
    .locals 0

    .line 0
    iget p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    return p0
.end method

.method public final copy(Landroid/graphics/Bitmap;JF)Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 0
    const-string p0, "prediction"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;-><init>(Landroid/graphics/Bitmap;JF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 0
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;

    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    iget-wide v5, p1, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iget p1, p1, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getConfidence()F
    .locals 0

    .line 23
    iget p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    return p0
.end method

.method public final getPrediction()Landroid/graphics/Bitmap;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 21
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getTime()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PredictionResult(prediction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->prediction:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->time:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/motorola/aismiledetection/runtime/domain/PredictionResult;->confidence:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
