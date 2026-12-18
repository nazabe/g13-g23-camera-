.class Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;
.super Ljava/lang/Thread;
.source "STBlurPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/singleblur/STBlurPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProcessThread"
.end annotation


# instance fields
.field callback:Lcom/android/camera/singleblur/STBlurPreviewCallback;

.field copyBuffer:[B

.field frontCamera:Z

.field height:I

.field private isRunning:Z

.field final syncObject:Ljava/lang/Object;

.field final synthetic this$0:Lcom/android/camera/singleblur/STBlurPreview;

.field width:I


# direct methods
.method constructor <init>(Lcom/android/camera/singleblur/STBlurPreview;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 394
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->syncObject:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 438
    :try_start_0
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    .line 439
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 440
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 8

    :goto_0
    const/4 v0, 0x0

    .line 411
    :try_start_0
    iget-boolean v1, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 412
    iget-object v1, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->syncObject:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 413
    :try_start_1
    iget-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->syncObject:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 414
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 415
    :try_start_2
    iget-boolean v1, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v1, :cond_0

    .line 421
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    return-void

    .line 416
    :cond_0
    :try_start_3
    iget-object v2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->this$0:Lcom/android/camera/singleblur/STBlurPreview;

    iget-object v3, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->copyBuffer:[B

    iget v4, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->width:I

    iget v5, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->height:I

    iget-boolean v6, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->frontCamera:Z

    iget-object v7, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->callback:Lcom/android/camera/singleblur/STBlurPreviewCallback;

    invoke-static/range {v2 .. v7}, Lcom/android/camera/singleblur/STBlurPreview;->access$500(Lcom/android/camera/singleblur/STBlurPreview;[BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 414
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v2
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 421
    :cond_1
    :goto_1
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    goto :goto_2

    :catchall_1
    move-exception v1

    goto :goto_3

    :catch_0
    move-exception v1

    .line 419
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :goto_2
    return-void

    .line 421
    :goto_3
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    .line 422
    throw v1
.end method

.method public declared-synchronized start()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 405
    :try_start_0
    iput-boolean v0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->isRunning:Z

    .line 406
    invoke-super {p0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 407
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public updateBuffer([BIIZLcom/android/camera/singleblur/STBlurPreviewCallback;)V
    .locals 0

    .line 425
    iput p2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->width:I

    .line 426
    iput p3, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->height:I

    .line 427
    iput-boolean p4, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->frontCamera:Z

    .line 428
    iput-object p5, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->callback:Lcom/android/camera/singleblur/STBlurPreviewCallback;

    .line 429
    iget-object p2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->copyBuffer:[B

    if-eqz p2, :cond_0

    array-length p3, p1

    array-length p2, p2

    if-eq p3, p2, :cond_1

    .line 430
    :cond_0
    array-length p2, p1

    new-array p2, p2, [B

    iput-object p2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->copyBuffer:[B

    .line 432
    :cond_1
    iget-object p2, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->syncObject:Ljava/lang/Object;

    monitor-enter p2

    .line 433
    :try_start_0
    iget-object p3, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->copyBuffer:[B

    array-length p4, p1

    const/4 p5, 0x0

    invoke-static {p1, p5, p3, p5, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 434
    iget-object p0, p0, Lcom/android/camera/singleblur/STBlurPreview$ProcessThread;->syncObject:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 435
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
