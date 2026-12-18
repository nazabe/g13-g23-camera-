.class public abstract Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;
.super Ljava/lang/Object;
.source "AIRuntime.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;,
        Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;,
        Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$XNNPACK;,
        Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$ANY;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u00086\u0018\u00002\u00020\u0001:\u0004\u0003\u0004\u0005\u0006B\u0007\u0008\u0004\u00a2\u0006\u0002\u0010\u0002\u0082\u0001\u0004\u0007\u0008\t\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;",
        "",
        "()V",
        "ANY",
        "CPU",
        "GPU",
        "XNNPACK",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$CPU;",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$GPU;",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$XNNPACK;",
        "Lcom/motorola/aismiledetection/runtime/backend/AIRuntime$ANY;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/motorola/aismiledetection/runtime/backend/AIRuntime;-><init>()V

    return-void
.end method
