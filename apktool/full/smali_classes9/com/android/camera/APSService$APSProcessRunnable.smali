.class public Lcom/android/camera/APSService$APSProcessRunnable;
.super Ljava/lang/Object;
.source "APSService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/APSService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "APSProcessRunnable"
.end annotation


# instance fields
.field public isDestroyed:Z

.field final synthetic this$0:Lcom/android/camera/APSService;


# direct methods
.method public constructor <init>(Lcom/android/camera/APSService;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 255
    iput-boolean p1, p0, Lcom/android/camera/APSService$APSProcessRunnable;->isDestroyed:Z

    return-void
.end method


# virtual methods
.method public destroy(Z)V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$402(Lcom/android/camera/APSService;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 269
    iput-boolean p1, p0, Lcom/android/camera/APSService$APSProcessRunnable;->isDestroyed:Z

    return-void
.end method

.method public ready()V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$402(Lcom/android/camera/APSService;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    :cond_0
    const/4 v0, 0x0

    .line 261
    iput-boolean v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->isDestroyed:Z

    return-void
.end method

.method public run()V
    .locals 5

    .line 274
    :goto_0
    iget-boolean v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->isDestroyed:Z

    if-nez v0, :cond_7

    const-string v0, "apsservice"

    .line 275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doAPSProcess isDoingProcess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2}, Lcom/android/camera/APSService;->access$500(Lcom/android/camera/APSService;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0, v1}, Lcom/android/camera/APSService;->access$502(Lcom/android/camera/APSService;Z)Z

    const-string v0, "apsservice"

    const-string v2, "doAPSProcess set isDoingProcess = false"

    .line 278
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$600(Lcom/android/camera/APSService;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "apsservice"

    const-string v1, "doAPSProcess stopSelf"

    .line 280
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object p0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    .line 285
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 286
    :try_start_1
    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 287
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 291
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 289
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 295
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 296
    :try_start_3
    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_6

    .line 297
    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/android/camera/APSService;->access$502(Lcom/android/camera/APSService;Z)Z

    const-string v2, "apsservice"

    const-string v3, "doAPSProcess set isDoingProcess = true"

    .line 298
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/APSProcessorItem;

    .line 305
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_3

    const-string v0, "apsservice"

    const-string v3, "doAPSProcess item"

    .line 307
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-virtual {v0, v2}, Lcom/android/camera/APSService;->doAPSItemProcess(Lcom/android/camera/APSProcessorItem;)V

    .line 310
    :cond_3
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v2

    monitor-enter v2

    :try_start_4
    const-string v0, "apsservice"

    .line 311
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "doAPSProcess remove size = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v4}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 313
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 315
    :cond_4
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$400(Lcom/android/camera/APSService;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x3

    if-ge v0, v3, :cond_5

    .line 316
    iget-object v0, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v0}, Lcom/android/camera/APSService;->access$700(Lcom/android/camera/APSService;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureModule;->onAPSstateChange(Z)V

    .line 318
    :cond_5
    monitor-exit v2

    goto/16 :goto_0

    :catchall_1
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    .line 301
    :cond_6
    :try_start_5
    iget-object v2, p0, Lcom/android/camera/APSService$APSProcessRunnable;->this$0:Lcom/android/camera/APSService;

    invoke-static {v2, v1}, Lcom/android/camera/APSService;->access$502(Lcom/android/camera/APSService;Z)Z

    const-string v1, "apsservice"

    const-string v2, "doAPSProcess set isDoingProcess = false"

    .line 302
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    monitor-exit v0

    goto/16 :goto_0

    :catchall_2
    move-exception p0

    .line 305
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0

    :cond_7
    return-void
.end method
