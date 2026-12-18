.class Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecideRunnable"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;


# direct methods
.method private constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;)V
    .locals 0

    .line 514
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;Lcom/android/camera/WideAnglePanoramaModuleProxy$1;)V
    .locals 0

    .line 514
    invoke-direct {p0, p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;)V

    return-void
.end method

.method private runMain()V
    .locals 3

    .line 520
    sget-object v0, Lcom/morphoinc/app/panoramagp31/CameraConstants;->EngineSynchronizedObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "CAM_WidePanoModule"

    const-string v2, "direction Decide Success!!!!"

    .line 521
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    iget-object v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    iget-object v1, v1, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    const/4 v2, 0x3

    invoke-static {v1, v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2002(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    .line 523
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->doPrePanoramaPreview()V

    .line 528
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 517
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DecideDirectionAttach$DecideRunnable;->runMain()V

    return-void
.end method
