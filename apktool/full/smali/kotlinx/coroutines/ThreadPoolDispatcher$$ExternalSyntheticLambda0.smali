.class public final synthetic Lkotlinx/coroutines/ThreadPoolDispatcher$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/ThreadPoolDispatcher;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/ThreadPoolDispatcher;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlinx/coroutines/ThreadPoolDispatcher$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/ThreadPoolDispatcher;

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 0
    iget-object p0, p0, Lkotlinx/coroutines/ThreadPoolDispatcher$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/ThreadPoolDispatcher;

    invoke-static {p0, p1}, Lkotlinx/coroutines/ThreadPoolDispatcher;->$r8$lambda$W24uUimg9kaJilc37Etkfwyjyfs(Lkotlinx/coroutines/ThreadPoolDispatcher;Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method
