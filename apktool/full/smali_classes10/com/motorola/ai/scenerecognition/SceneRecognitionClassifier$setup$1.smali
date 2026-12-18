.class final Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SceneRecognition.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->setup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"
    }
    d2 = {
        "Lkotlinx/coroutines/CoroutineScope;",
        "",
        "<anonymous>"
    }
    k = 0x3
    mv = {
        0x1,
        0x6,
        0x0
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.motorola.ai.scenerecognition.SceneRecognitionClassifier$setup$1"
    f = "SceneRecognition.kt"
    i = {}
    l = {
        0x1c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;


# direct methods
.method constructor <init>(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;",
            ">;)V"
        }
    .end annotation

    .line 0
    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 0
    new-instance p1, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;

    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    invoke-direct {p1, p0, p2}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;-><init>(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .param p1    # Lkotlinx/coroutines/CoroutineScope;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 0
    invoke-virtual {p0, p1, p2}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1    # Ljava/lang/Object;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 24
    iget v1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .line 30
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 25
    iget-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    new-instance v1, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    new-instance v3, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;

    iget-object v4, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    invoke-static {v4}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$getApplication$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Landroid/app/Application;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;-><init>(Landroid/app/Application;)V

    invoke-direct {v1, v3}, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;-><init>(Lcom/motorola/ai/scenerecognition/repository/TFLiteSceneClassifier;)V

    invoke-static {p1, v1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$setSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;)V

    .line 26
    iget-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    new-instance v1, Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;

    invoke-static {p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$getSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v3}, Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;-><init>(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V

    invoke-static {p1, v1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$setApplySceneRecognition$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;)V

    .line 27
    iget-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    new-instance v1, Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;

    invoke-static {p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$getSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v3}, Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;-><init>(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V

    invoke-static {p1, v1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$setLoadSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;)V

    .line 28
    iget-object p1, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    invoke-static {p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$getLoadSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    iput v2, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->label:I

    invoke-virtual {p1, p0}, Lcom/motorola/ai/scenerecognition/repository/LoadSceneRecognitionModel;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 29
    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier$setup$1;->this$0:Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;

    new-instance p1, Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;

    invoke-static {p0}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$getSceneModelRepo$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;)Lcom/motorola/ai/scenerecognition/repository/SceneModelRepositoryImpl;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, v0}, Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;-><init>(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V

    invoke-static {p0, p1}, Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;->access$setReleaseSceneRecognitionModel$p(Lcom/motorola/ai/scenerecognition/SceneRecognitionClassifier;Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;)V

    .line 30
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
