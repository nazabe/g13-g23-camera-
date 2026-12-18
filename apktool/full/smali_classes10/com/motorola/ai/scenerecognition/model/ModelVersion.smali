.class public final enum Lcom/motorola/ai/scenerecognition/model/ModelVersion;
.super Ljava/lang/Enum;
.source "ModelVersion.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0013\u0008\u0080\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B[\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000b\u0012\u0006\u0010\u000c\u001a\u00020\r\u0012\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f\u00a2\u0006\u0002\u0010\u0011R\u0019\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000b\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0016R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0016R\u0017\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0016j\u0002\u0008!j\u0002\u0008\"\u00a8\u0006#"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        "",
        "version",
        "",
        "fileName",
        "fileExtension",
        "inputTensor",
        "outputTensor",
        "numClasses",
        "",
        "classes",
        "",
        "thresholdRule",
        "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "supportedEngines",
        "",
        "Lcom/motorola/ai/scenerecognition/model/TrainingEngine;",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Lcom/motorola/ai/scenerecognition/model/ThresholdRule;Ljava/util/List;)V",
        "getClasses",
        "()[Ljava/lang/String;",
        "[Ljava/lang/String;",
        "getFileExtension",
        "()Ljava/lang/String;",
        "getFileName",
        "getInputTensor",
        "getNumClasses",
        "()I",
        "getOutputTensor",
        "getSupportedEngines",
        "()Ljava/util/List;",
        "getThresholdRule",
        "()Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "getVersion",
        "TF_LITE",
        "SNPE",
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
.field private static final synthetic $VALUES:[Lcom/motorola/ai/scenerecognition/model/ModelVersion;

.field public static final enum SNPE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

.field public static final enum TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;


# instance fields
.field private final classes:[Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final fileExtension:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final fileName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final inputTensor:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final numClasses:I

.field private final outputTensor:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final supportedEngines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/motorola/ai/scenerecognition/model/TrainingEngine;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final version:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method private static final synthetic $values()[Lcom/motorola/ai/scenerecognition/model/ModelVersion;
    .locals 2

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    sget-object v1, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->SNPE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    filled-new-array {v0, v1}, [Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 25

    .line 23
    new-instance v12, Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    const-string v1, "TF_LITE"

    const/4 v2, 0x0

    const-string v3, "TensorFlow Lite"

    const-string v4, "scene_recog_2_9_4"

    const-string v5, ".tflite"

    const-string v6, "input_1:0"

    const-string v7, "Identity:0"

    .line 29
    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->access$getLabels$p()[Ljava/lang/String;

    move-result-object v0

    array-length v8, v0

    .line 30
    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->access$getLabels$p()[Ljava/lang/String;

    move-result-object v9

    .line 31
    sget-object v23, Lcom/motorola/ai/scenerecognition/model/ThresholdRule;->VALID_CLASSES:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 32
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/TrainingEngine;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/TrainingEngine;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    move-object v0, v12

    move-object/from16 v10, v23

    .line 23
    invoke-direct/range {v0 .. v11}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Lcom/motorola/ai/scenerecognition/model/ThresholdRule;Ljava/util/List;)V

    sput-object v12, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->TF_LITE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    .line 34
    new-instance v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    const-string v14, "SNPE"

    const/4 v15, 0x1

    const-string v16, "SNPE"

    const-string v17, "scene_recog_2_9_4"

    const-string v18, ".dlc"

    const-string v19, "input_1:0"

    const-string v20, "StatefulPartitionedCall/functional_1/concatenate/concat:0"

    .line 40
    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->access$getLabels$p()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    .line 41
    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ModelVersionKt;->access$getLabels$p()[Ljava/lang/String;

    move-result-object v22

    .line 43
    sget-object v2, Lcom/motorola/ai/scenerecognition/model/TrainingEngine;->SNPE:Lcom/motorola/ai/scenerecognition/model/TrainingEngine;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    move-object v13, v0

    move/from16 v21, v1

    .line 34
    invoke-direct/range {v13 .. v24}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Lcom/motorola/ai/scenerecognition/model/ThresholdRule;Ljava/util/List;)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->SNPE:Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    invoke-static {}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->$values()[Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    move-result-object v0

    sput-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->$VALUES:[Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Lcom/motorola/ai/scenerecognition/model/ThresholdRule;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I[",
            "Ljava/lang/String;",
            "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
            "Ljava/util/List<",
            "+",
            "Lcom/motorola/ai/scenerecognition/model/TrainingEngine;",
            ">;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput-object p3, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->version:Ljava/lang/String;

    .line 14
    iput-object p4, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->fileName:Ljava/lang/String;

    .line 15
    iput-object p5, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->fileExtension:Ljava/lang/String;

    .line 16
    iput-object p6, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->inputTensor:Ljava/lang/String;

    .line 17
    iput-object p7, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->outputTensor:Ljava/lang/String;

    .line 18
    iput p8, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->numClasses:I

    .line 19
    iput-object p9, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->classes:[Ljava/lang/String;

    .line 20
    iput-object p10, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 21
    iput-object p11, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->supportedEngines:Ljava/util/List;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/motorola/ai/scenerecognition/model/ModelVersion;
    .locals 1

    .line 0
    const-class v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    return-object p0
.end method

.method public static values()[Lcom/motorola/ai/scenerecognition/model/ModelVersion;
    .locals 1

    .line 0
    sget-object v0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->$VALUES:[Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    return-object v0
.end method


# virtual methods
.method public final getClasses()[Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 19
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->classes:[Ljava/lang/String;

    return-object p0
.end method

.method public final getFileExtension()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 15
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->fileExtension:Ljava/lang/String;

    return-object p0
.end method

.method public final getFileName()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 14
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->fileName:Ljava/lang/String;

    return-object p0
.end method

.method public final getInputTensor()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 16
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->inputTensor:Ljava/lang/String;

    return-object p0
.end method

.method public final getNumClasses()I
    .locals 0

    .line 18
    iget p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->numClasses:I

    return p0
.end method

.method public final getOutputTensor()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 17
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->outputTensor:Ljava/lang/String;

    return-object p0
.end method

.method public final getSupportedEngines()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/motorola/ai/scenerecognition/model/TrainingEngine;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 21
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->supportedEngines:Ljava/util/List;

    return-object p0
.end method

.method public final getThresholdRule()Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 20
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    return-object p0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 13
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->version:Ljava/lang/String;

    return-object p0
.end method
