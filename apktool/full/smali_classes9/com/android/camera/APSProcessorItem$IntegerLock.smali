.class Lcom/android/camera/APSProcessorItem$IntegerLock;
.super Ljava/lang/Object;
.source "APSProcessorItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/APSProcessorItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IntegerLock"
.end annotation


# instance fields
.field private value:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput p1, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I

    return-void
.end method


# virtual methods
.method public declared-synchronized get()I
    .locals 1

    monitor-enter p0

    .line 92
    :try_start_0
    iget v0, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized incrementAndGet(I)I
    .locals 1

    monitor-enter p0

    .line 96
    :try_start_0
    iget v0, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I

    .line 97
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 98
    iget p1, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized set(I)V
    .locals 0

    monitor-enter p0

    .line 102
    :try_start_0
    iput p1, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized waitUntilIs(I)V
    .locals 2

    monitor-enter p0

    .line 107
    :catch_0
    :goto_0
    :try_start_0
    iget v0, p0, Lcom/android/camera/APSProcessorItem$IntegerLock;->value:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v0, p1, :cond_0

    const-wide/16 v0, 0xbb8

    .line 109
    :try_start_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 114
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
