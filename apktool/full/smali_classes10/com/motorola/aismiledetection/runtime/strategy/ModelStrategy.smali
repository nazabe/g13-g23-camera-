.class public abstract Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;
.super Ljava/lang/Object;
.source "ModelStrategy.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010%\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008 \u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J*\u0010\u000f\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u00102\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00110\u0013H&J\u0008\u0010\u0004\u001a\u00020\u0005H&J\u0018\u0010\u0014\u001a\u0012\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0015\u0018\u00010\u0010H&J\u0008\u0010\u0016\u001a\u00020\u0017H&J\u0018\u0010\u0018\u001a\u0012\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0015\u0018\u00010\u0010H&J\u0008\u0010\u0019\u001a\u00020\u0017H&R\u0014\u0010\u0006\u001a\u00020\u0007X\u0084\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u0002\u001a\u00020\u0003X\u0084\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\u0004\u001a\u00020\u0005X\u0084\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;",
        "",
        "app",
        "Landroid/app/Application;",
        "filename",
        "",
        "aiRuntime",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V",
        "getAiRuntime",
        "()Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "getApp",
        "()Landroid/app/Application;",
        "getFilename",
        "()Ljava/lang/String;",
        "execute",
        "",
        "",
        "inputs",
        "",
        "inputShape",
        "",
        "load",
        "",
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
.field private final aiRuntime:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final app:Landroid/app/Application;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final filename:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Application;Ljava/lang/String;Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;)V
    .locals 1
    .param p1    # Landroid/app/Application;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "app"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filename"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "aiRuntime"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->app:Landroid/app/Application;

    .line 19
    iput-object p2, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->filename:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->aiRuntime:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;

    return-void
.end method


# virtual methods
.method public abstract execute(Ljava/util/Map;)Ljava/util/Map;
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
.end method

.method public abstract filename()Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end method

.method protected final getAiRuntime()Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 20
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->aiRuntime:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;

    return-object p0
.end method

.method protected final getApp()Landroid/app/Application;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 18
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->app:Landroid/app/Application;

    return-object p0
.end method

.method protected final getFilename()Ljava/lang/String;
    .locals 0
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 19
    iget-object p0, p0, Lcom/motorola/aismiledetection/runtime/strategy/ModelStrategy;->filename:Ljava/lang/String;

    return-object p0
.end method

.method public abstract inputShape()Ljava/util/Map;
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
.end method

.method public abstract load()Z
.end method

.method public abstract outputShape()Ljava/util/Map;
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
.end method

.method public abstract release()Z
.end method
