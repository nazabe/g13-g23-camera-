.class Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;
.super Lcom/morphoinc/app/panoramagp31/AttachRunnable;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewAttach"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;
    }
.end annotation


# instance fields
.field private mIsAttachEnd:Z

.field private mResultCode:I

.field private final postAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;

.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method public constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 1

    .line 548
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;-><init>()V

    const/4 p1, 0x0

    .line 545
    iput-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    .line 546
    new-instance p1, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V

    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->postAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;

    return-void
.end method

.method private attach([I[DLcom/morphoinc/app/sdk/CaptureImage;)Z
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;

    move-result-object v0

    invoke-interface {v0, p3, p2, p1}, Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;->attach(Lcom/morphoinc/app/sdk/CaptureImage;[D[I)I

    move-result p2

    .line 638
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "attach_status2-->"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    aget p1, p1, v0

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mEnginest = "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", CaptureSt="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaUI;->getPanoCaptureSts()Z

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_WidePanoModule"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_0

    .line 640
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mMorphoPanoramaGP.attach error ret:"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private checkAttachEnd([D[I)V
    .locals 7

    .line 648
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;

    move-result-object v0

    const/4 v1, 0x0

    aget-wide v2, p1, v1

    const/4 v4, 0x1

    aget-wide v5, p1, v4

    invoke-virtual {v0, v2, v3, v5, v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->detect(DD)I

    move-result p1

    .line 649
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkAttachEnd, detect_result = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, p2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CAM_WidePanoModule"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x2

    if-eq p1, v0, :cond_0

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    if-eq p1, v4, :cond_0

    goto :goto_0

    .line 654
    :cond_0
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    .line 655
    iput-boolean v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    .line 661
    :goto_0
    aget p2, p2, v1

    const/16 v0, 0x800

    if-eq p2, v0, :cond_1

    const/16 v0, 0x1000

    if-ne p2, v0, :cond_2

    .line 662
    :cond_1
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    .line 663
    iput-boolean v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    .line 665
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    if-nez v0, :cond_4

    if-nez p1, :cond_4

    const/4 v0, 0x2

    const/4 v2, 0x4

    if-eq p2, v0, :cond_3

    if-ne p2, v2, :cond_4

    :cond_3
    move p1, v2

    .line 668
    :cond_4
    iget-object p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;->setDetectResult(I)V

    .line 669
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaModuleProxy$UiUpdateRunnable;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V

    .line 671
    iget-boolean p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    if-eqz p1, :cond_5

    return-void

    .line 674
    :cond_5
    iget-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;

    move-result-object p1

    invoke-virtual {p1}, Lcom/morphoinc/app/panoramagp31/direction/DirectionFunction;->isImageComplete()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 675
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    .line 676
    iput-boolean v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    :cond_6
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v0, 0x2

    new-array v0, v0, [D

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    .line 558
    :try_start_0
    iget-object v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/morphoinc/app/sdk/CaptureImage;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$700()Lcom/morphoinc/app/sdk/CaptureImage;

    move-result-object v3

    if-eq v5, v3, :cond_4

    .line 559
    invoke-virtual {p0, v5}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->setImage(Lcom/morphoinc/app/sdk/CaptureImage;)V

    .line 560
    sget-object v3, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 562
    :try_start_2
    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->isEngineRunning()Z

    move-result v6

    if-nez v6, :cond_0

    const-string v0, "CAM_WidePanoModule"

    const-string v1, "PreviewAttach thread exit. (engine is stop.)"

    .line 563
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->closeSrc()V

    .line 565
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    .line 566
    monitor-exit v3

    return-void

    .line 568
    :cond_0
    invoke-direct {p0, v2, v0, v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->attach([I[DLcom/morphoinc/app/sdk/CaptureImage;)Z

    move-result v6

    .line 569
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 570
    :try_start_3
    invoke-virtual {p0}, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->closeSrc()V

    if-nez v6, :cond_1

    const-string v0, "CAM_WidePanoModule"

    const-string v1, "PreviewAttach.run() attach error."

    .line 572
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    iput v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    goto/16 :goto_3

    .line 577
    :cond_1
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    const/4 v6, 0x0

    if-gtz v3, :cond_2

    .line 578
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2300(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    .line 579
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3, v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2202(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    goto :goto_1

    .line 581
    :cond_2
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2210(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    :goto_1
    const-string v3, "CAM_WidePanoModule"

    .line 583
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "center00 -->"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v8, v0, v6

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "CAM_WidePanoModule"

    .line 584
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "center11 -->"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v7, v0, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    invoke-direct {p0, v0, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->checkAttachEnd([D[I)V

    const-string v3, "CAM_WidePanoModule"

    .line 586
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mIsAttachEnd = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    iget-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mIsAttachEnd:Z

    if-eqz v3, :cond_3

    goto :goto_3

    .line 590
    :cond_3
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    const/4 v6, 0x4

    invoke-static {v3, v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2002(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    .line 591
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->postAttachRunnable:Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$PostAttachRunnable;

    invoke-static {v3, v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v3, v5

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 569
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    move-object v3, v5

    goto :goto_2

    :catch_1
    move-exception v0

    .line 595
    :goto_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 596
    iput v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    move-object v5, v3

    .line 598
    :cond_4
    :goto_3
    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$700()Lcom/morphoinc/app/sdk/CaptureImage;

    move-result-object v0

    if-ne v5, v0, :cond_5

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "PreviewAttach thread exit. (request exit)"

    .line 599
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 602
    :cond_5
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->mResultCode:I

    .line 603
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    new-instance v2, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach$1;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$PreviewAttach;I)V

    invoke-static {v1, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1100(Lcom/android/camera/WideAnglePanoramaModuleProxy;Ljava/lang/Runnable;)V

    const-string p0, "CAM_WidePanoModule"

    const-string v0, "PreviewAttach thread exit."

    .line 609
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
