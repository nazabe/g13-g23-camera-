.class Lcom/android/camera/photos/ProcessingMediaManager$1$1;
.super Ljava/lang/Thread;
.source "ProcessingMediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/photos/ProcessingMediaManager$1;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/photos/ProcessingMediaManager$1;


# direct methods
.method constructor <init>(Lcom/android/camera/photos/ProcessingMediaManager$1;Ljava/lang/Runnable;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/android/camera/photos/ProcessingMediaManager$1$1;->this$1:Lcom/android/camera/photos/ProcessingMediaManager$1;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/16 v0, 0xa

    .line 69
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 70
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    return-void
.end method
