.class public final Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;
.super Ljava/lang/Object;
.source "ModelBackend.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J(\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c\u0018\u00010\n2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\nJ\u0006\u0010\u000e\u001a\u00020\u000bJ\u0016\u0010\u000f\u001a\u0012\u0012\u0004\u0012\u00020\u000b\u0012\u0006\u0012\u0004\u0018\u00010\u0011\u0018\u00010\u0010J\u0016\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u0014J\u0016\u0010\u0015\u001a\u0012\u0012\u0004\u0012\u00020\u000b\u0012\u0006\u0012\u0004\u0018\u00010\u0011\u0018\u00010\u0010J\u0006\u0010\u0016\u001a\u00020\u0006R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;",
        "",
        "app",
        "Landroid/app/Application;",
        "(Landroid/app/Application;)V",
        "isLoaded",
        "",
        "strategy",
        "Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;",
        "execute",
        "",
        "",
        "",
        "inputs",
        "filename",
        "inputShape",
        "",
        "",
        "load",
        "aiRuntime",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "outputShape",
        "release",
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
.field private final app:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private isLoaded:Z

.field private strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "app"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->app:Landroid/app/Application;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/util/Map;)Ljava/util/Map;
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

    const-string v0, "inputs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    if-nez p0, :cond_0

    const-string p0, "strategy"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->execute(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final filename()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 99
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    if-nez p0, :cond_0

    const-string p0, "strategy"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->filename()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final inputShape()Ljava/util/Map;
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

    .line 88
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    if-nez p0, :cond_0

    const-string p0, "strategy"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->inputShape()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final load(Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)Z
    .locals 2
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

    const-string v0, "aiRuntime"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    new-instance v0, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;

    .line 43
    iget-object v1, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->app:Landroid/app/Application;

    .line 42
    invoke-direct {v0, v1, p1, p2}, Lcom/motorola/aismiledetection/runtime/strategy/TFLiteModelStrategy;-><init>(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V

    iput-object v0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    .line 54
    invoke-virtual {v0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->load()Z

    move-result p0

    return p0
.end method

.method public final outputShape()Ljava/util/Map;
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

    .line 94
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    if-nez p0, :cond_0

    const-string p0, "strategy"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->outputShape()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final release()Z
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/backend/ModelBackend;->strategy:Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;

    if-nez p0, :cond_0

    const-string p0, "strategy"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-virtual {p0}, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->release()Z

    move-result p0

    return p0
.end method
