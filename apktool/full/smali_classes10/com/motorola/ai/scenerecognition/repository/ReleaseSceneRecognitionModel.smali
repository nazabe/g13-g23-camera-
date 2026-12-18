.class public final Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;
.super Ljava/lang/Object;
.source "ReleaseSceneRecognitionModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0005\u001a\u00020\u0006H\u0086\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;",
        "",
        "sceneModel",
        "Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;",
        "(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V",
        "invoke",
        "",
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
.field private final sceneModel:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V
    .locals 1
    .param p1    # Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "sceneModel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;->sceneModel:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;

    return-void
.end method


# virtual methods
.method public final invoke()V
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/ReleaseSceneRecognitionModel;->sceneModel:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;

    invoke-interface {p0}, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;->release()V

    return-void
.end method
