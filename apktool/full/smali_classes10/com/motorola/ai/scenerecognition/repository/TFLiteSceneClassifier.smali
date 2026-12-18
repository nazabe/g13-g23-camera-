.class public final Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;
.super Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;
.source "TFLiteSceneClassifier.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTFLiteSceneClassifier.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TFLiteSceneClassifier.kt\ncom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier\n+ 2 Extensions.kt\ncom/motorola/ai/scenerecognition/ExtensionsKt\n*L\n1#1,167:1\n17#2,3:168\n17#2,3:171\n37#2,3:174\n17#2,3:177\n58#2,3:180\n17#2,3:183\n58#2,3:186\n17#2,3:189\n17#2,3:192\n17#2,3:195\n*S KotlinDebug\n*F\n+ 1 TFLiteSceneClassifier.kt\ncom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier\n*L\n50#1:168,3\n53#1:171,3\n69#1:174,3\n86#1:177,3\n97#1:180,3\n102#1:183,3\n105#1:186,3\n106#1:189,3\n109#1:192,3\n118#1:195,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0000\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0014H\u0016J\u0008\u0010\u0016\u001a\u00020\u0012H\u0016J\u0018\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\u000c8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;",
        "Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;",
        "app",
        "Landroid/app/Application;",
        "(Landroid/app/Application;)V",
        "getApp",
        "()Landroid/app/Application;",
        "gpuDelegate",
        "Lorg/tensorflow/lite/gpu/GpuDelegate;",
        "inputValues",
        "Ljava/nio/ByteBuffer;",
        "modelVersion",
        "Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        "getModelVersion",
        "()Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        "tfLite",
        "Lorg/tensorflow/lite/Interpreter;",
        "close",
        "",
        "implClassify",
        "",
        "inputs",
        "load",
        "memoryMapFile",
        "Ljava/nio/MappedByteBuffer;",
        "assetManager",
        "Landroid/content/res/AssetManager;",
        "fileName",
        "",
        "Companion",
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
.field public static final Companion:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final DIMENSION_SIZE:I = 0xe0

.field private static final ONE_MILLION:F = 1000000.0f

.field private static final RGB_CHANNELS_AMOUNT:I = 0x3


# instance fields
.field private final app:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private gpuDelegate:Lorg/tensorflow/lite/gpu/GpuDelegate;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private inputValues:Ljava/nio/ByteBuffer;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private tfLite:Lorg/tensorflow/lite/Interpreter;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 0
    new-instance v0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->Companion:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .locals 4
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "app"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getInputTensor()Ljava/lang/String;

    move-result-object v1

    .line 32
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getOutputTensor()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getNumClasses()I

    move-result v3

    .line 34
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getThresholdRule()Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    move-result-object v0

    .line 30
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;-><init>(Ljava/lang/String;Ljava/lang/String;ILcom/motorola/ai/scenerecognition/model/ThresholdRule;)V

    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->app:Landroid/app/Application;

    const/16 p1, 0xe0

    .line 42
    invoke-virtual {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->setNetHeight(I)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->setNetWidth(I)V

    return-void
.end method

.method private final memoryMapFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    const-string p1, "assetManager.openFd(fileName)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    new-instance p1, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 144
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    .line 145
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    .line 146
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v4

    .line 148
    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    .line 147
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    const-string p1, "fileChannel.map(\n       \u2026 declaredLength\n        )"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 17
    sget-object v0, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Release resources."

    .line 118
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/tensorflow/lite/Interpreter;->close()V

    .line 121
    :goto_0
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->gpuDelegate:Lorg/tensorflow/lite/gpu/GpuDelegate;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lorg/tensorflow/lite/gpu/GpuDelegate;->close()V

    .line 122
    :goto_1
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_2
    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;

    .line 125
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->gpuDelegate:Lorg/tensorflow/lite/gpu/GpuDelegate;

    .line 126
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public final getApp()Landroid/app/Application;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 30
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->app:Landroid/app/Application;

    return-object p0
.end method

.method public getModelVersion()Lcom/motorola/ai/scenerecognition/model/ModelVersion;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 158
    sget-object p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    return-object p0
.end method

.method public implClassify([F)[F
    .locals 9
    .param p1    # [F
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "inputs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    sget-object v0, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Classify scene."

    .line 86
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->getNumClasses()I

    move-result v0

    new-array v0, v0, [F

    filled-new-array {v0}, [[F

    move-result-object v0

    .line 90
    iget-object v1, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 p0, 0x0

    goto/16 :goto_3

    .line 91
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 92
    iget-object v1, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 93
    :goto_0
    array-length v1, p1

    move v5, v2

    :goto_1
    if-ge v5, v1, :cond_3

    aget v6, p1, v5

    add-int/lit8 v5, v5, 0x1

    .line 94
    iget-object v7, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 58
    :cond_3
    sget-object p1, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object v1

    .line 97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Loading input took "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v3

    long-to-float v3, v6

    const v4, 0x49742400    # 1000000.0f

    div-float/2addr v3, v4

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 100
    iget-object v1, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    iget-object v7, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v7, v0}, Lorg/tensorflow/lite/Interpreter;->run(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 101
    :goto_2
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-nez p0, :cond_5

    .line 17
    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Empty tfLite model."

    .line 102
    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :cond_5
    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Inference took "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    long-to-float v5, v7

    div-float/2addr v5, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    .line 106
    aget-object p1, v0, v2

    invoke-static {p1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object p1

    const-string v1, "toString(outputValues[0])"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 90
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_3
    if-nez p0, :cond_6

    .line 17
    sget-object p0, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Classifier not loaded. Empty classification result."

    .line 109
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    :cond_6
    aget-object p0, v0, v2

    return-object p0
.end method

.method public load()V
    .locals 5

    .line 17
    sget-object v0, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Load model."

    .line 50
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iget-object v1, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;

    if-eqz v1, :cond_0

    .line 17
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "There\'s already a loaded model"

    .line 53
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->app:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 59
    :try_start_0
    new-instance v1, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v1}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    .line 60
    sget-object v2, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    invoke-virtual {v2}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getFileExtension()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 67
    new-instance v3, Lorg/tensorflow/lite/Interpreter;

    const-string v4, "am"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v2}, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->memoryMapFile(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    invoke-direct {v3, v0, v1}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V

    iput-object v3, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->tfLite:Lorg/tensorflow/lite/Interpreter;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 37
    sget-object v1, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {v1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-virtual {v0}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "IOException"

    :cond_1
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :goto_0
    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->getNetHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->getNetWidth()I

    move-result v1

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3

    mul-int/lit8 v0, v0, 0x4

    .line 73
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 72
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->inputValues:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_2

    goto :goto_1

    .line 76
    :cond_2
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :goto_1
    return-void
.end method
