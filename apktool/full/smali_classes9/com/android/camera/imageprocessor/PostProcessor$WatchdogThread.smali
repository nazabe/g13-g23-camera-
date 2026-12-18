.class Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;
.super Ljava/lang/Thread;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/PostProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WatchdogThread"
.end annotation


# instance fields
.field private counter:I

.field private isAlive:Z

.field private isMonitor:Z

.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;


# direct methods
.method constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;)V
    .locals 0

    .line 783
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x1

    .line 784
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isAlive:Z

    const/4 p1, 0x0

    .line 785
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isMonitor:Z

    .line 786
    iput p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->counter:I

    return-void
.end method

.method private bark()V
    .locals 3

    const-string v0, "CAM_PostProcessor"

    const-string v1, "It takes too long to get the images and process the filter!"

    .line 816
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    iget-object v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {v0}, Lcom/android/camera/imageprocessor/PostProcessor;->getFilterIndex()I

    move-result v0

    .line 818
    iget-object v1, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/camera/imageprocessor/PostProcessor;->setFilter(I)Z

    .line 819
    iget-object p0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    invoke-virtual {p0, v0}, Lcom/android/camera/imageprocessor/PostProcessor;->setFilter(I)Z

    return-void
.end method


# virtual methods
.method public kill()V
    .locals 1

    const/4 v0, 0x0

    .line 813
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isAlive:Z

    return-void
.end method

.method public run()V
    .locals 2

    .line 788
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isAlive:Z

    if-eqz v0, :cond_1

    const-wide/16 v0, 0xc8

    .line 790
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 793
    :catch_0
    iget-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isMonitor:Z

    if-eqz v0, :cond_0

    .line 794
    iget v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->counter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->counter:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    .line 796
    invoke-direct {p0}, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->bark()V

    :cond_1
    return-void
.end method

.method public startMonitor()V
    .locals 1

    const/4 v0, 0x1

    .line 804
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isMonitor:Z

    return-void
.end method

.method public stopMonitor()V
    .locals 1

    const/4 v0, 0x0

    .line 808
    iput-boolean v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->isMonitor:Z

    .line 809
    iput v0, p0, Lcom/android/camera/imageprocessor/PostProcessor$WatchdogThread;->counter:I

    return-void
.end method
