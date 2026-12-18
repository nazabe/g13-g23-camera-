.class public final Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;
.super Ljava/lang/Object;
.source "SceneRecognition.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSceneRecognition.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SceneRecognition.kt\ncom/motorola/ai/scenerecognition/SceneRecognitionClassifier\n+ 2 Extensions.kt\ncom/motorola/ai/scenerecognition/ExtensionsKt\n*L\n1#1,58:1\n17#2,3:59\n*S KotlinDebug\n*F\n+ 1 SceneRecognition.kt\ncom/motorola/ai/scenerecognition/SceneRecognitionClassifier\n*L\n41#1:59,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0012J\u0006\u0010\u0013\u001a\u00020\u0012R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;",
        "",
        "application",
        "Landroid/app/Application;",
        "(Landroid/app/Application;)V",
        "applySceneRecognition",
        "Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;",
        "loadSceneRecognitionModel",
        "Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;",
        "releaseSceneRecognitionModel",
        "Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;",
        "sceneModelRepo",
        "Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;",
        "classify",
        "Lcom/motorola/ai/scenerecognition/model/SceneResult;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "releaseModel",
        "",
        "setup",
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


# instance fields
.field private final application:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private applySceneRecognition:Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private loadSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private releaseSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private sceneModelRepo:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;
    .annotation build Lorg/jetbrains/annotations/Nullable;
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

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->application:Landroid/app/Application;

    return-void
.end method

.method public static final synthetic access$getApplication$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Landroid/app/Application;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->application:Landroid/app/Application;

    return-object p0
.end method

.method public static final synthetic access$getLoadSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->loadSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;

    return-object p0
.end method

.method public static final synthetic access$getSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->sceneModelRepo:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    return-object p0
.end method

.method public static final synthetic access$setApplySceneRecognition$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->applySceneRecognition:Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;

    return-void
.end method

.method public static final synthetic access$setLoadSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->loadSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;

    return-void
.end method

.method public static final synthetic access$setReleaseSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->releaseSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;

    return-void
.end method

.method public static final synthetic access$setSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->sceneModelRepo:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    return-void
.end method


# virtual methods
.method public final classify(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->applySceneRecognition:Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;->invoke(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;

    move-result-object p0

    .line 17
    :goto_0
    sget-object p1, Lcom/motorola/ai/scenerecognition/Logger;->INSTANCE:Lcom/motorola/ai/scenerecognition/Logger;

    invoke-virtual {p1}, Lcom/motorola/ai/scenerecognition/Logger;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Classified = "

    .line 41
    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public final releaseModel()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->releaseSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;->invoke()V

    :goto_0
    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->sceneModelRepo:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    .line 53
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->applySceneRecognition:Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;

    .line 54
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->loadSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;

    .line 55
    iput-object v0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->releaseSceneRecognitionModel:Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;

    return-void
.end method

.method public final setup()V
    .locals 2

    .line 24
    new-instance v0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;-><init>(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
