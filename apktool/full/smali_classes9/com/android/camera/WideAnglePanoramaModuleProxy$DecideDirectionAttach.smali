.class Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;
.super Lcom/morphoinc/app/panoramagp31/AttachRunnable;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecideDirectionAttach"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;,
        Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method public constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    const/4 v0, 0x2

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v0, [D

    .line 455
    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/morphoinc/app/sdk/CaptureImage;

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$700()Lcom/morphoinc/app/sdk/CaptureImage;

    move-result-object v4

    if-eq v3, v4, :cond_8

    .line 456
    invoke-virtual {p0, v3}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->setImage(Lcom/morphoinc/app/sdk/CaptureImage;)V

    .line 457
    sget-object v4, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v4
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 458
    :try_start_1
    iget-object v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v0, "CAM_WidePanoModule"

    const-string v2, "DecideDirectionAttach thread exit. (engine is stop.)"

    .line 459
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->closeSrc()V

    .line 461
    monitor-exit v4

    return-void

    :cond_1
    const/4 v5, 0x1

    new-array v6, v5, [I

    .line 466
    iget-object v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    move-result-object v7

    invoke-interface {v7, v3, v2, v6}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->attach(Lcom/morphoinc/app/sdk/CaptureImage;[D[I)I

    move-result v7

    const-string v8, "lyblyb"

    .line 467
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "attach_status-->"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x0

    aget v6, v6, v10

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->closeSrc()V

    .line 469
    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    const v8, -0x3fffffff    # -2.0000002f

    if-ne v7, v8, :cond_2

    move v8, v5

    goto :goto_1

    :cond_2
    move v8, v10

    :goto_1
    invoke-static {v6, v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$902(Lcom/android/camera/WideAnglePanoramaModuleProxy;Z)Z

    if-eqz v7, :cond_4

    .line 471
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "CAM_WidePanoModule"

    .line 472
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMorphoPanoramaGP.attach error ret:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    :cond_3
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    new-instance v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;

    invoke-direct {v2, p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    invoke-static {v0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V

    .line 475
    monitor-exit v4

    return-void

    .line 477
    :cond_4
    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->direction:I

    invoke-static {v6, v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1300(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 479
    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v6

    .line 480
    iget-object v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->direction:I

    if-ne v6, v7, :cond_6

    .line 481
    monitor-exit v4

    goto/16 :goto_0

    .line 484
    :cond_5
    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->direction:I

    :cond_6
    new-array v7, v0, [I

    .line 487
    iget-object v8, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    move-result-object v8

    invoke-interface {v8, v7}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->getOutputImageSize([I)I

    move-result v8

    if-eqz v8, :cond_7

    const-string v9, "CAM_WidePanoModule"

    .line 489
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "MorphoSensorFusion.getOutputImageSize error ret:0x%08X"

    new-array v13, v5, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v13, v10

    invoke-static {v11, v12, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :cond_7
    iget-object v8, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    aget v9, v7, v10

    invoke-static {v8, v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1502(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    .line 492
    iget-object v8, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    aget v5, v7, v5

    invoke-static {v8, v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1602(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    .line 493
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 494
    :try_start_2
    iget-object v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4, v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1700(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)V

    .line 496
    iget-object v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    move-result-object v4

    invoke-virtual {v4}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->enabled()Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    if-eqz v4, :cond_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 493
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    .line 507
    :cond_8
    :goto_2
    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$700()Lcom/morphoinc/app/sdk/CaptureImage;

    move-result-object v0

    if-ne v3, v0, :cond_9

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "DecideDirectionAttach thread exit. (request exit)"

    .line 508
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 511
    :cond_9
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    new-instance v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;

    invoke-direct {v2, p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    invoke-static {v0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    .line 502
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 503
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    new-instance v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;

    invoke-direct {v2, p0, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideFailRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    invoke-static {v0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V

    return-void
.end method
