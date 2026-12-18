.class public abstract Lcom/motorola/aismiledetection/runtime/domain/AIModel;
.super Ljava/lang/Object;
.source "AIModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/aismiledetection/runtime/domain/AIModel$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAIModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AIModel.kt\ncom/motorola/aismiledetection/runtime/domain/AIModel\n+ 2 LogExtensions.kt\ncom/motorola/aismiledetection/extensions/LogExtensionsKt\n*L\n1#1,127:1\n64#2,3:128\n*S KotlinDebug\n*F\n+ 1 AIModel.kt\ncom/motorola/aismiledetection/runtime/domain/AIModel\n*L\n49#1:128,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008 \u0018\u0000 \'*\u0004\u0008\u0000\u0010\u0001*\u0004\u0008\u0001\u0010\u00022\u00020\u0003:\u0001\'B\u000f\u0012\u0006\u0010\u001b\u001a\u00020\u001a\u00a2\u0006\u0004\u0008%\u0010&J\u0016\u0010\t\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006J\u0013\u0010\u000b\u001a\u00020\nH\u0086@\u00f8\u0001\u0000\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0017\u0010\u000e\u001a\u00028\u00012\u0006\u0010\r\u001a\u00028\u0000H&\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ*\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u00102\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00110\u0010H\u0004J\u0008\u0010\u0014\u001a\u00020\u0008H\u0004J\u0016\u0010\u0017\u001a\u0012\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0016\u0018\u00010\u0015J\u0016\u0010\u0018\u001a\u0012\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u0016\u0018\u00010\u0015J\u0006\u0010\u0019\u001a\u00020\u0004R\u0014\u0010\u001b\u001a\u00020\u001a8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u001b\u0010\u001cR\"\u0010\u001d\u001a\u00020\u00088\u0006@\u0006X\u0086\u000e\u00a2\u0006\u0012\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001d\u0010\u001f\"\u0004\u0008 \u0010!R\u0016\u0010#\u001a\u00020\"8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008#\u0010$\u0082\u0002\u0004\n\u0002\u0008\u0019\u00a8\u0006("
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/domain/AIModel;",
        "P",
        "R",
        "",
        "",
        "filename",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "runtime",
        "",
        "load",
        "",
        "unload",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "input",
        "applyPrediction",
        "(Ljava/lang/Object;)Ljava/lang/Object;",
        "",
        "",
        "inputMap",
        "execute",
        "release",
        "",
        "",
        "getInputShape",
        "getOutputShape",
        "getFilename",
        "Landroid/app/Application;",
        "application",
        "Landroid/app/Application;",
        "isModelLoaded",
        "Z",
        "()Z",
        "setModelLoaded",
        "(Z)V",
        "Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;",
        "modelBackend",
        "Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;",
        "<init>",
        "(Landroid/app/Application;)V",
        "Companion",
        "aismiledetection_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
.end annotation


# static fields
.field public static final Companion:Lcom/motorola/aismiledetection/runtime/domain/AIModel$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final ONE_MILLION:F = 1000000.0f


# instance fields
.field private final application:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private isModelLoaded:Z

.field private modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 0
    new-instance v0, Lcom/motorola/aismiledetection/runtime/domain/AIModel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/aismiledetection/runtime/domain/AIModel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->Companion:Lcom/motorola/aismiledetection/runtime/domain/AIModel$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->application:Landroid/app/Application;

    .line 30
    new-instance v0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-direct {v0, p1}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;-><init>(Landroid/app/Application;)V

    iput-object v0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    return-void
.end method


# virtual methods
.method public abstract applyPrediction(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)TR;"
        }
    .end annotation
.end method

.method protected final execute(Ljava/util/Map;)Ljava/util/Map;
    .locals 1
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

    const-string v0, "inputMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->execute(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final getFilename()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 121
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->filename()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getInputShape()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 110
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->inputShape()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final getOutputShape()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 116
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->outputShape()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final isModelLoaded()Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->isModelLoaded:Z

    return p0
.end method

.method public final load(Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "filename"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runtime"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 42
    iget-object v2, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {v2, p1, p2}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->load(Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 46
    iput-boolean p1, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->isModelLoaded:Z

    .line 47
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    sub-long/2addr p1, v0

    .line 64
    sget-object v0, Lcom/motorola/aismiledetection/log/Logger;->INSTANCE:Lcom/motorola/aismiledetection/log/Logger;

    invoke-virtual {v0}, Lcom/motorola/aismiledetection/log/Logger;->getTag()Ljava/lang/String;

    move-result-object v0

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loaded model: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {v2}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->filename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    long-to-float p1, p1

    const p2, 0x49742400    # 1000000.0f

    div-float/2addr p1, p2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-boolean p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->isModelLoaded:Z

    return p0
.end method

.method protected final release()Z
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->modelBackend:Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;

    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->release()Z

    move-result p0

    return p0
.end method

.method public final setModelLoaded(Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/motorola/aismiledetection/runtime/domain/AIModel;->isModelLoaded:Z

    return-void
.end method

.method public final unload(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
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

    .line 56
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
