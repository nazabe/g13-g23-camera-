.class Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;
.super Ljava/lang/Thread;
.source "UvSHPanoEngineer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/panorama/UvSHPanoEngineer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PanoStitchThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;


# direct methods
.method private constructor <init>(Lcom/android/camera/panorama/UvSHPanoEngineer;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/panorama/UvSHPanoEngineer;Lcom/android/camera/panorama/UvSHPanoEngineer$1;)V
    .locals 0

    .line 394
    invoke-direct {p0, p1}, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;-><init>(Lcom/android/camera/panorama/UvSHPanoEngineer;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 398
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 399
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$100(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    const-wide/16 v2, 0x14

    .line 401
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 405
    :catch_0
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/camera/panorama/YuvObject;

    if-nez v0, :cond_2

    .line 410
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    goto :goto_0

    :cond_2
    const-string v2, "CAM_UvSHPanoModule"

    .line 415
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Before StitchImg width = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/camera/panorama/YuvObject;->width:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " nv21Buffer.height = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/camera/panorama/YuvObject;->height:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " flag = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    iget v4, v4, Lcom/android/camera/panorama/UvSHPanoEngineer;->iStitchFlag:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " outputIndex = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    iget v5, v4, Lcom/android/camera/panorama/UvSHPanoEngineer;->outputIndex:I

    add-int/lit8 v6, v5, 0x1

    iput v6, v4, Lcom/android/camera/panorama/UvSHPanoEngineer;->outputIndex:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v2}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$300(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 421
    :try_start_1
    iget-object v3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v3}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$400(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/camera/panorama/PanoStitcher;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 425
    iget-object v3, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v3}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$400(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/camera/panorama/PanoStitcher;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/camera/panorama/PanoStitcher;->stitchImgProcess(Lcom/camera/panorama/YuvObject;)Lcom/camera/panorama/YuvObject;

    move-result-object v0

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 430
    :goto_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "CAM_UvSHPanoModule"

    .line 431
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "After StitchImg Status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/camera/panorama/YuvObject;->status:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget v2, v0, Lcom/camera/panorama/YuvObject;->status:I

    const/16 v3, 0x64

    const/4 v4, 0x0

    if-ge v2, v3, :cond_7

    if-ne v2, v1, :cond_5

    const-string v0, "CAM_UvSHPanoModule"

    const-string v2, "Finish get image data"

    .line 435
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$100(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 437
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 438
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$500(Lcom/android/camera/panorama/UvSHPanoEngineer;)Z

    .line 439
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0, v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$600(Lcom/android/camera/panorama/UvSHPanoEngineer;I)V

    .line 440
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 441
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object p0

    invoke-interface {p0, v1, v4}, Lcom/android/camera/panorama/IPanoEventCallback;->onPanoStatus(II)V

    :cond_4
    return-void

    :cond_5
    const-string v1, "CAM_UvSHPanoModule"

    .line 446
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Result len = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/camera/panorama/YuvObject;->buffer:[B

    array-length v5, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " width = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/camera/panorama/YuvObject;->width:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " height = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/camera/panorama/YuvObject;->height:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 458
    iput v3, v1, Landroid/os/Message;->what:I

    .line 459
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 460
    iget-object v2, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    iget-object v2, v2, Lcom/android/camera/panorama/UvSHPanoEngineer;->mEventHandler:Lcom/android/camera/panorama/UvSHPanoEngineer$EventHandler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 461
    iget v1, v0, Lcom/camera/panorama/YuvObject;->status:I

    if-lez v1, :cond_6

    .line 462
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 463
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object v1

    iget v0, v0, Lcom/camera/panorama/YuvObject;->status:I

    invoke-interface {v1, v0, v4}, Lcom/android/camera/panorama/IPanoEventCallback;->onPanoStatus(II)V

    goto/16 :goto_0

    .line 466
    :cond_6
    iget-object v0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    iput v4, v0, Lcom/android/camera/panorama/UvSHPanoEngineer;->iProcessState:I

    goto/16 :goto_0

    :cond_7
    const-string v1, "CAM_UvSHPanoModule"

    const-string v2, "Result Error finish"

    .line 469
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$100(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 471
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$200(Lcom/android/camera/panorama/UvSHPanoEngineer;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 472
    iget v1, v0, Lcom/camera/panorama/YuvObject;->status:I

    const/16 v2, 0x6e

    if-eq v1, v2, :cond_8

    const/16 v2, 0x65

    if-eq v1, v2, :cond_8

    const/16 v2, 0x66

    if-eq v1, v2, :cond_8

    if-ne v1, v3, :cond_9

    .line 476
    :cond_8
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$500(Lcom/android/camera/panorama/UvSHPanoEngineer;)Z

    .line 478
    :cond_9
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    iget v2, v0, Lcom/camera/panorama/YuvObject;->status:I

    invoke-static {v1, v2}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$600(Lcom/android/camera/panorama/UvSHPanoEngineer;I)V

    .line 479
    iget-object v1, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 480
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {p0}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$700(Lcom/android/camera/panorama/UvSHPanoEngineer;)Lcom/android/camera/panorama/IPanoEventCallback;

    move-result-object p0

    const/16 v1, 0x12c

    iget v0, v0, Lcom/camera/panorama/YuvObject;->status:I

    invoke-interface {p0, v1, v0}, Lcom/android/camera/panorama/IPanoEventCallback;->onPanoStatus(II)V

    :cond_a
    return-void

    :catchall_0
    move-exception p0

    .line 430
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 491
    :cond_b
    iget-object p0, p0, Lcom/android/camera/panorama/UvSHPanoEngineer$PanoStitchThread;->this$0:Lcom/android/camera/panorama/UvSHPanoEngineer;

    invoke-static {p0, v1}, Lcom/android/camera/panorama/UvSHPanoEngineer;->access$600(Lcom/android/camera/panorama/UvSHPanoEngineer;I)V

    return-void
.end method
