.class public final Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;
.super Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
.source "AIRuntime.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GPU"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "()V",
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


# static fields
.field public static final INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 0
    new-instance v0, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;

    invoke-direct {v0}, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;-><init>()V

    sput-object v0, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;->INSTANCE:Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, v0}, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method
