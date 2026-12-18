.class public final Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;
.super Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;
.source "TFLiteModelStrategy.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTFLiteModelStrategy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TFLiteModelStrategy.kt\ncom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy\n+ 2 LogExtensions.kt\ncom/motorola/aismiledetection/extensions/LogExtensionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,312:1\n20#2,3:313\n20#2,3:316\n20#2,3:319\n20#2,3:322\n20#2,3:325\n20#2,3:328\n20#2,3:332\n1#3:331\n*S KotlinDebug\n*F\n+ 1 TFLiteModelStrategy.kt\ncom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy\n*L\n95#1:313,3\n130#1:316,3\n146#1:319,3\n160#1:322,3\n172#1:325,3\n197#1:328,3\n301#1:332,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010%\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u0005\u0008\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\u0010\u0010\u000c\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u0005H\u0002J\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0005H\u0002J\u0018\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0005H\u0002J\u0018\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0005H\u0002J\u0018\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0005H\u0002J*\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u00162\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00170\u0019H\u0016J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J*\u0010\u001a\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u00162\u0012\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u001d0\u0016H\u0002J\u0016\u0010\u001e\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u001f0\u0016H\u0016J\u0008\u0010 \u001a\u00020!H\u0016J\u0016\u0010\"\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u001f0\u0016H\u0016J)\u0010#\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010$2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00170\u0019H\u0002\u00a2\u0006\u0002\u0010%J\u0016\u0010&\u001a\u0010\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u001d\u0018\u00010\u0016H\u0002J\u0008\u0010\'\u001a\u00020!H\u0016J\u0014\u0010(\u001a\u0004\u0018\u00010\u00052\u0008\u0010\r\u001a\u0004\u0018\u00010\u0005H\u0002R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;",
        "Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;",
        "application",
        "Landroid/app/Application;",
        "filename",
        "",
        "aiRuntime",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V",
        "interpreter",
        "Lorg/tensorflow/lite/Interpreter;",
        "tfLiteName",
        "addTrailingTensorIndex",
        "tensorName",
        "applyAutoDelegate",
        "",
        "tfLiteModel",
        "Ljava/nio/ByteBuffer;",
        "applyCPU",
        "applyGPU",
        "applyXNNPack",
        "execute",
        "",
        "",
        "inputs",
        "",
        "geOutputs",
        "interpreterOutputs",
        "",
        "",
        "inputShape",
        "",
        "load",
        "",
        "outputShape",
        "prepareInput",
        "",
        "(Ljava/util/Map;)[Ljava/nio/ByteBuffer;",
        "prepareOutput",
        "release",
        "removeTrailingTensorIndex",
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
.field private interpreter:Lorg/tensorflow/lite/Interpreter;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private tfLiteName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filename"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "aiRuntime"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;-><init>(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V

    const-string p1, ""

    .line 38
    iput-object p1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->tfLiteName:Ljava/lang/String;

    return-void
.end method

.method private final addTrailingTensorIndex(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 p0, 0x2

    const/4 v0, 0x0

    const-string v1, ":0"

    const/4 v2, 0x0

    .line 281
    invoke-static {p1, v1, v2, p0, v0}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private final applyAutoDelegate(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 6

    const-string v0, "Failed to initialize model "

    const-string v1, "Tflite Model Strategy"

    const-string v2, "Created TFLite interpreter corresponding to model "

    .line 112
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyGPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    :goto_0
    sget-object p0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    .line 130
    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 116
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " with GPU delegate. Attempting XNNPack."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 115
    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 120
    :try_start_2
    invoke-direct {p0, p1, p2}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyXNNPack(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 123
    :catch_1
    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " with XNNPack delegate. Attempting CPU."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    invoke-direct {p0, p1, p2}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyCPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    .line 20
    :goto_2
    sget-object p1, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p1}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p1

    .line 130
    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    throw p0
.end method

.method private final applyCPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 2

    .line 169
    new-instance v0, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v0}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    .line 170
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/tensorflow/lite/Interpreter$Options;->setNumThreads(I)Lorg/tensorflow/lite/Interpreter$Options;

    .line 171
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    invoke-direct {v1, p1, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    .line 20
    sget-object p0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TFLite model initialized successfully with CPU for "

    .line 172
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final applyGPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 3

    .line 141
    new-instance v0, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v0}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    .line 142
    new-instance v1, Lorg/tensorflow/lite/gpu/GpuDelegate$Options;

    invoke-direct {v1}, Lorg/tensorflow/lite/gpu/GpuDelegate$Options;-><init>()V

    const/4 v2, 0x0

    .line 143
    invoke-virtual {v1, v2}, Lorg/tensorflow/lite/gpu/GpuDelegate$Options;->setPrecisionLossAllowed(Z)Lorg/tensorflow/lite/gpu/GpuDelegate$Options;

    .line 144
    new-instance v2, Lorg/tensorflow/lite/gpu/GpuDelegate;

    invoke-direct {v2, v1}, Lorg/tensorflow/lite/gpu/GpuDelegate;-><init>(Lorg/tensorflow/lite/gpu/GpuDelegate$Options;)V

    invoke-virtual {v0, v2}, Lorg/tensorflow/lite/Interpreter$Options;->addDelegate(Lorg/tensorflow/lite/Delegate;)Lorg/tensorflow/lite/Interpreter$Options;

    .line 145
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    invoke-direct {v1, p1, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    .line 20
    sget-object p0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Initialized GPU delegate for model "

    .line 146
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final applyXNNPack(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 2

    .line 156
    new-instance v0, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v0}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    .line 157
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/tensorflow/lite/Interpreter$Options;->setNumThreads(I)Lorg/tensorflow/lite/Interpreter$Options;

    const/4 v1, 0x1

    .line 158
    invoke-virtual {v0, v1}, Lorg/tensorflow/lite/Interpreter$Options;->setUseXNNPACK(Z)Lorg/tensorflow/lite/Interpreter$Options;

    .line 159
    new-instance v1, Lorg/tensorflow/lite/Interpreter;

    invoke-direct {v1, p1, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    .line 20
    sget-object p0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TFLite model initialized successfully with XNNPack for "

    .line 160
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final geOutputs(Ljava/util/Map;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation

    .line 256
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 257
    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 258
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 260
    invoke-virtual {v1, v4}, Lorg/tensorflow/lite/Interpreter;->getOutputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v5

    if-nez v5, :cond_1

    move-object v5, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Lorg/tensorflow/lite/Tensor;->name()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 262
    invoke-virtual {v1, v4}, Lorg/tensorflow/lite/Interpreter;->getOutputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v4

    invoke-virtual {v4}, Lorg/tensorflow/lite/Tensor;->numElements()I

    move-result v4

    new-array v4, v4, [F

    .line 264
    instance-of v6, v3, Ljava/nio/ByteBuffer;

    if-eqz v6, :cond_2

    check-cast v3, Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    if-nez v3, :cond_3

    goto :goto_3

    .line 265
    :cond_3
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    :goto_3
    if-nez v3, :cond_4

    goto :goto_4

    .line 266
    :cond_4
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v3, v4}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    .line 267
    :goto_4
    invoke-direct {p0, v5}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->addTrailingTensorIndex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method private final prepareInput(Ljava/util/Map;)[Ljava/nio/ByteBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;)[",
            "Ljava/nio/ByteBuffer;"
        }
    .end annotation

    .line 209
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-string v1, "allocateDirect(inputs.keys.size)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [B

    .line 211
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 214
    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 215
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 216
    invoke-direct {p0, v3}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->removeTrailingTensorIndex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 217
    invoke-virtual {v1, v3}, Lorg/tensorflow/lite/Interpreter;->getInputIndex(Ljava/lang/String;)I

    move-result v3

    .line 218
    invoke-virtual {v1, v3}, Lorg/tensorflow/lite/Interpreter;->getInputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v4

    const-string v5, "it.getInputTensor(idx)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v4}, Lorg/tensorflow/lite/Tensor;->shape()[I

    move-result-object v5

    invoke-virtual {v4}, Lorg/tensorflow/lite/Tensor;->dataType()Lorg/tensorflow/lite/DataType;

    move-result-object v4

    .line 220
    invoke-static {v5, v4}, Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;->createFixedSize([ILorg/tensorflow/lite/DataType;)Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;

    move-result-object v4

    .line 222
    invoke-virtual {v4}, Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    aput-object v4, v0, v3

    .line 223
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private final prepareOutput()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 237
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 238
    :cond_0
    invoke-virtual {p0}, Lorg/tensorflow/lite/Interpreter;->getOutputTensorCount()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x1

    .line 239
    invoke-virtual {p0, v2}, Lorg/tensorflow/lite/Interpreter;->getOutputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v4

    const-string v5, "it.getOutputTensor(idx)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 241
    invoke-virtual {v4}, Lorg/tensorflow/lite/Tensor;->shape()[I

    move-result-object v5

    invoke-virtual {v4}, Lorg/tensorflow/lite/Tensor;->dataType()Lorg/tensorflow/lite/DataType;

    move-result-object v4

    invoke-static {v5, v4}, Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;->createFixedSize([ILorg/tensorflow/lite/DataType;)Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;

    move-result-object v4

    const-string v5, "createFixedSize(tensor.shape(), tensor.dataType())"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4}, Lorg/tensorflow/lite/support/tensorbuffer/TensorBuffer;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    const-string v5, "buffer.buffer"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-lt v3, v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private final removeTrailingTensorIndex(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 p0, 0x2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    :cond_0
    move v2, v0

    goto :goto_0

    :cond_1
    const-string v1, ":0"

    const/4 v2, 0x0

    .line 292
    invoke-static {p1, v1, v0, p0, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    :goto_0
    if-eqz v2, :cond_2

    .line 293
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string p0, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    return-object p1
.end method


# virtual methods
.method public execute(Ljava/util/Map;)Ljava/util/Map;
    .locals 5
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
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    const-string v0, "inputs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    invoke-direct {p0, p1}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->prepareInput(Ljava/util/Map;)[Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 185
    invoke-direct {p0}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->prepareOutput()Ljava/util/Map;

    move-result-object v0

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 188
    iget-object v3, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 190
    invoke-virtual {v3, p1, v0}, Lorg/tensorflow/lite/Interpreter;->runForMultipleInputsOutputs([Ljava/lang/Object;Ljava/util/Map;)V

    .line 20
    :cond_1
    :goto_0
    sget-object p1, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p1}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p1

    .line 197
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Took %d ms"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "java.lang.String.format(format, *args)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_2

    const/4 p0, 0x0

    goto :goto_1

    .line 199
    :cond_2
    invoke-direct {p0, v0}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->geOutputs(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public filename()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 310
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->tfLiteName:Ljava/lang/String;

    return-object p0
.end method

.method public inputShape()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 46
    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-eqz v1, :cond_7

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {v1}, Lorg/tensorflow/lite/Interpreter;->getInputTensorCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    goto :goto_6

    .line 48
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_7

    const/4 v3, 0x0

    :goto_1
    add-int/lit8 v4, v3, 0x1

    .line 50
    iget-object v5, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v5, :cond_2

    :goto_2
    move-object v5, v2

    goto :goto_3

    :cond_2
    invoke-virtual {v5, v3}, Lorg/tensorflow/lite/Interpreter;->getInputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v5}, Lorg/tensorflow/lite/Tensor;->shape()[I

    move-result-object v5

    .line 51
    :goto_3
    iget-object v6, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v6, :cond_4

    :goto_4
    move-object v3, v2

    goto :goto_5

    :cond_4
    invoke-virtual {v6, v3}, Lorg/tensorflow/lite/Interpreter;->getInputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v3}, Lorg/tensorflow/lite/Tensor;->name()Ljava/lang/String;

    move-result-object v3

    :goto_5
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 52
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-lt v4, v1, :cond_6

    goto :goto_6

    :cond_6
    move v3, v4

    goto :goto_1

    :cond_7
    :goto_6
    return-object v0
.end method

.method public load()Z
    .locals 3

    .line 88
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getApp()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/tensorflow/lite/support/common/FileUtil;->loadMappedFile(Landroid/content/Context;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    const-string v1, "loadMappedFile(app, filename)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getAiRuntime()Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;

    move-result-object v1

    .line 90
    sget-object v2, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$ANY;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$ANY;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyAutoDelegate(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    goto :goto_0

    .line 91
    :cond_0
    sget-object v2, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyGPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    goto :goto_0

    .line 92
    :cond_1
    sget-object v2, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$XNNPACK;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$XNNPACK;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyXNNPack(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    goto :goto_0

    .line 93
    :cond_2
    sget-object v2, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->applyCPU(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    .line 99
    :goto_0
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->getFilename()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->tfLiteName:Ljava/lang/String;

    const/4 p0, 0x1

    return p0

    .line 20
    :cond_3
    sget-object p0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "This delegation is not supported by this runtime"

    .line 95
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public outputShape()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 65
    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-eqz v1, :cond_7

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v1}, Lorg/tensorflow/lite/Interpreter;->getOutputTensorCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    goto :goto_6

    .line 67
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_7

    const/4 v3, 0x0

    :goto_1
    add-int/lit8 v4, v3, 0x1

    .line 69
    iget-object v5, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v5, :cond_2

    :goto_2
    move-object v5, v2

    goto :goto_3

    :cond_2
    invoke-virtual {v5, v3}, Lorg/tensorflow/lite/Interpreter;->getOutputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v5}, Lorg/tensorflow/lite/Tensor;->shape()[I

    move-result-object v5

    .line 70
    :goto_3
    iget-object v6, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v6, :cond_4

    :goto_4
    move-object v3, v2

    goto :goto_5

    :cond_4
    invoke-virtual {v6, v3}, Lorg/tensorflow/lite/Interpreter;->getOutputTensor(I)Lorg/tensorflow/lite/Tensor;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v3}, Lorg/tensorflow/lite/Tensor;->name()Ljava/lang/String;

    move-result-object v3

    :goto_5
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 71
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-lt v4, v1, :cond_6

    goto :goto_6

    :cond_6
    move v3, v4

    goto :goto_1

    :cond_7
    :goto_6
    return-object v0
.end method

.method public release()Z
    .locals 2

    .line 20
    sget-object v0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {v0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Release tflite resources."

    .line 301
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget-object v0, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->interpreter:Lorg/tensorflow/lite/Interpreter;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/tensorflow/lite/Interpreter;->close()V

    :goto_0
    const-string v0, ""

    .line 303
    iput-object v0, p0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;->tfLiteName:Ljava/lang/String;

    const/4 p0, 0x1

    return p0
.end method
