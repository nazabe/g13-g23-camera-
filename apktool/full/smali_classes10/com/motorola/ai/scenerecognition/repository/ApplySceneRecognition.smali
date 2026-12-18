.class public final Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;
.super Ljava/lang/Object;
.source "ApplySceneRecognition.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0011\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0086\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;",
        "",
        "sceneModel",
        "Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;",
        "(Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;)V",
        "invoke",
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

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;->sceneModel:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "image"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iget-object p0, p0, Lcom/motorola/ai/scenerecognition/repository/ApplySceneRecognition;->sceneModel:Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;

    invoke-interface {p0, p1}, Lcom/motorola/ai/scenerecognition/repository/SceneModelRepository;->runModel(Landroid/graphics/Bitmap;)Lcom/motorola/ai/scenerecognition/model/SceneResult;

    move-result-object p0

    return-object p0
.end method
