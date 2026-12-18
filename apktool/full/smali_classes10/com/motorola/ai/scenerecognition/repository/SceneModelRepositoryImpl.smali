.class public final Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;
.super Ljava/lang/Object;
.source "SceneModelRepositoryImpl.kt"

# interfaces
.implements Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0011\u0010\u0007\u001a\u00020\u0008H\u0096@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\tJ\u0008\u0010\n\u001a\u00020\u0008H\u0016J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u0082\u0002\u0004\n\u0002\u0008\u0019\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;",
        "Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;",
        "tfLiteClassifier",
        "Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;",
        "(Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;)V",
        "getTfLiteClassifier",
        "()Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;",
        "load",
        "",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "release",
        "runModel",
        "Lcom/motorola/ai/scenerecognition/model/SceneResult;",
        "image",
        "Landroid/graphics/Bitmap;",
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
.field private final tfLiteClassifier:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;)V
    .locals 1
    .param p1    # Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "tfLiteClassifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;->tfLiteClassifier:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;

    return-void
.end method


# virtual methods
.method public final getTfLiteClassifier()Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 22
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;->tfLiteClassifier:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;

    return-object p0
.end method

.method public load(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 32
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl$load$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl$load$2;-><init>(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public release()V
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;->tfLiteClassifier:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;

    invoke-virtual {p0}, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;->close()V

    return-void
.end method

.method public runModel(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "image"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;->tfLiteClassifier:Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;

    invoke-virtual {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneClassifier;->classify(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;

    move-result-object p0

    return-object p0
.end method
