.class public abstract Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;
.super Ljava/lang/Object;
.source "SceneClassifier.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$Companion;,
        Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008 \u0018\u0000 :2\u00020\u0001:\u0001:B)\u0008\u0004\u0012\u0006\u0010\u0014\u001a\u00020\u0013\u0012\u0006\u0010\u001a\u001a\u00020\u0013\u0012\u0006\u0010\u001d\u001a\u00020\u0004\u0012\u0006\u0010\"\u001a\u00020!\u00a2\u0006\u0004\u00088\u00109J\u0010\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0002J\u0010\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0002J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0002J\u0010\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0002J\u0010\u0010\t\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0002J\u0008\u0010\u000b\u001a\u00020\nH&J\u0010\u0010\r\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\u0002H&J\u0008\u0010\u000e\u001a\u00020\nH&J\u0010\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0010\u001a\u00020\u000fH\u0016R\"\u0010\u0014\u001a\u00020\u00138\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u0008\u0014\u0010\u0015\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\"\u0010\u001a\u001a\u00020\u00138\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u0008\u001a\u0010\u0015\u001a\u0004\u0008\u001b\u0010\u0017\"\u0004\u0008\u001c\u0010\u0019R\u001a\u0010\u001d\u001a\u00020\u00048\u0004X\u0084\u0004\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001f\u0010 R\"\u0010\"\u001a\u00020!8\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u0008\"\u0010#\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'R\u0017\u0010)\u001a\u00020(8\u0006\u00a2\u0006\u000c\n\u0004\u0008)\u0010*\u001a\u0004\u0008+\u0010,R\"\u0010-\u001a\u00020\u00048\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u0008-\u0010\u001e\u001a\u0004\u0008.\u0010 \"\u0004\u0008/\u00100R\"\u00101\u001a\u00020\u00048\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0012\n\u0004\u00081\u0010\u001e\u001a\u0004\u00082\u0010 \"\u0004\u00083\u00100R\u0016\u00107\u001a\u0004\u0018\u0001048&X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u00085\u00106\u00a8\u0006;"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;",
        "",
        "",
        "values",
        "",
        "argmax",
        "defaultRuleArgmax",
        "validPlusBackgroundRuleArgmax",
        "validClassesRuleArgmax",
        "backgroundRuleArgmax",
        "",
        "load",
        "inputs",
        "implClassify",
        "close",
        "Landroid/graphics/Bitmap;",
        "bmp",
        "Lcom/motorola/ai/scenerecognition/model/SceneResult;",
        "classify",
        "",
        "inputTensorName",
        "Ljava/lang/String;",
        "getInputTensorName",
        "()Ljava/lang/String;",
        "setInputTensorName",
        "(Ljava/lang/String;)V",
        "outputTensorName",
        "getOutputTensorName",
        "setOutputTensorName",
        "numClasses",
        "I",
        "getNumClasses",
        "()I",
        "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "thresholdRule",
        "Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "getThresholdRule",
        "()Lcom/motorola/ai/scenerecognition/model/ThresholdRule;",
        "setThresholdRule",
        "(Lcom/motorola/ai/scenerecognition/model/ThresholdRule;)V",
        "Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;",
        "preprocessor",
        "Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;",
        "getPreprocessor",
        "()Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;",
        "netHeight",
        "getNetHeight",
        "setNetHeight",
        "(I)V",
        "netWidth",
        "getNetWidth",
        "setNetWidth",
        "Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        "getModelVersion",
        "()Lcom/motorola/ai/scenerecognition/model/ModelVersion;",
        "modelVersion",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;ILcom/motorola/ai/scenerecognition/model/ThresholdRule;)V",
        "Companion",
        "scenerecognition-v1.00_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
.end annotation


# static fields
.field public static final BACKGROUND_THRESHOLD:F = 0.5f

.field public static final Companion:Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final VALID_THRESHOLD:F = 0.7f


# instance fields
.field private inputTensorName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private netHeight:I

.field private netWidth:I

.field private final numClasses:I

.field private outputTensorName:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final preprocessor:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 0
    new-instance v0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->Companion:Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$Companion;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;ILcom/motorola/ai/scenerecognition/model/ThresholdRule;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4    # Lcom/motorola/ai/scenerecognition/model/ThresholdRule;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "inputTensorName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outputTensorName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "thresholdRule"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->inputTensorName:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->outputTensorName:Ljava/lang/String;

    .line 27
    iput p3, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->numClasses:I

    .line 28
    iput-object p4, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    .line 31
    new-instance p1, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;

    invoke-direct {p1}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;-><init>()V

    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->preprocessor:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;

    return-void
.end method

.method private final argmax([F)I
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->thresholdRule:Lcom/motorola/ai/scenerecognition/model/ThresholdRule;

    sget-object v1, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 100
    invoke-direct {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->defaultRuleArgmax([F)I

    move-result p0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 98
    :cond_1
    invoke-direct {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->validPlusBackgroundRuleArgmax([F)I

    move-result p0

    goto :goto_0

    .line 96
    :cond_2
    invoke-direct {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->validClassesRuleArgmax([F)I

    move-result p0

    goto :goto_0

    .line 94
    :cond_3
    invoke-direct {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->backgroundRuleArgmax([F)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final backgroundRuleArgmax([F)I
    .locals 5

    const/4 p0, 0x0

    .line 169
    aget v0, p1, p0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    return p0

    .line 174
    :cond_0
    array-length v0, p1

    move v1, p0

    :goto_0
    if-ge p0, v0, :cond_2

    add-int/lit8 v2, p0, 0x1

    .line 175
    aget v3, p1, p0

    aget v4, p1, v1

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    move v1, p0

    :cond_1
    move p0, v2

    goto :goto_0

    :cond_2
    return v1
.end method

.method private final defaultRuleArgmax([F)I
    .locals 6

    .line 112
    array-length p0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v5, v1

    move v1, v0

    move v0, v5

    :goto_0
    if-ge v0, p0, :cond_1

    add-int/lit8 v2, v0, 0x1

    .line 113
    aget v3, p1, v0

    aget v4, p1, v1

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    move v1, v0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method private final validClassesRuleArgmax([F)I
    .locals 5

    .line 149
    array-length p0, p1

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-ge v0, p0, :cond_1

    add-int/lit8 v2, v0, 0x1

    .line 154
    aget v3, p1, v0

    aget v4, p1, v1

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    move v1, v0

    :cond_0
    move v0, v2

    goto :goto_0

    .line 158
    :cond_1
    aget p0, p1, v1

    const p1, 0x3f333333    # 0.7f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_2

    const/4 v1, 0x0

    :cond_2
    return v1
.end method

.method private final validPlusBackgroundRuleArgmax([F)I
    .locals 6

    .line 128
    array-length p0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v0

    :goto_0
    if-ge v1, p0, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 133
    aget v4, p1, v1

    aget v5, p1, v2

    cmpl-float v4, v4, v5

    if-lez v4, :cond_0

    move v2, v1

    :cond_0
    move v1, v3

    goto :goto_0

    .line 137
    :cond_1
    aget p0, p1, v2

    const p1, 0x3f333333    # 0.7f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    return v0
.end method


# virtual methods
.method public classify(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;
    .locals 21
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "bmp"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 71
    iget v4, v0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netHeight:I

    iget v5, v0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netWidth:I

    const/4 v6, 0x0

    invoke-static {v1, v4, v5, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 72
    iget-object v4, v0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->preprocessor:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;

    const-string v5, "scaledBmp"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;->preprocess(Landroid/graphics/Bitmap;)[F

    move-result-object v1

    .line 73
    invoke-virtual {v0, v1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->implClassify([F)[F

    move-result-object v12

    .line 74
    invoke-direct {v0, v12}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->argmax([F)I

    move-result v1

    .line 76
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 78
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->getModelVersion()Lcom/motorola/ai/scenerecognition/model/ModelVersion;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/model/ModelVersion;->getClasses()[Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    new-array v0, v6, [Ljava/lang/String;

    .line 80
    :cond_1
    array-length v6, v0

    if-ge v1, v6, :cond_2

    .line 81
    new-instance v6, Lcom/motorola/ai/scenerecognition/model/SceneResult;

    aget-object v8, v0, v1

    aget v9, v12, v1

    sub-long v10, v4, v2

    move-object v7, v6

    invoke-direct/range {v7 .. v12}, Lcom/motorola/ai/scenerecognition/model/SceneResult;-><init>(Ljava/lang/String;FJ[F)V

    goto :goto_1

    .line 82
    :cond_2
    new-instance v6, Lcom/motorola/ai/scenerecognition/model/SceneResult;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xf

    const/16 v20, 0x0

    move-object v13, v6

    invoke-direct/range {v13 .. v20}, Lcom/motorola/ai/scenerecognition/model/SceneResult;-><init>(Ljava/lang/String;FJ[FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_1
    return-object v6
.end method

.method public abstract close()V
.end method

.method public abstract getModelVersion()Lcom/motorola/ai/scenerecognition/model/ModelVersion;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end method

.method protected final getNetHeight()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netHeight:I

    return p0
.end method

.method protected final getNetWidth()I
    .locals 0

    .line 34
    iget p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netWidth:I

    return p0
.end method

.method protected final getNumClasses()I
    .locals 0

    .line 27
    iget p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->numClasses:I

    return p0
.end method

.method public final getPreprocessor()Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 31
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->preprocessor:Lcom/motorola/ai/scenerecognition/image/BitmapPreprocessor;

    return-object p0
.end method

.method public abstract implClassify([F)[F
    .param p1    # [F
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end method

.method public abstract load()V
.end method

.method protected final setNetHeight(I)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netHeight:I

    return-void
.end method

.method protected final setNetWidth(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->netWidth:I

    return-void
.end method
