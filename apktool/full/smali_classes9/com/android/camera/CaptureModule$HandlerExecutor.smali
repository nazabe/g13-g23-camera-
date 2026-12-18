.class Lcom/android/camera/CaptureModule$HandlerExecutor;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HandlerExecutor"
.end annotation


# instance fields
.field private final ihandler:Landroid/os/Handler;

.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;Landroid/os/Handler;)V
    .locals 0

    .line 8063
    iput-object p1, p0, Lcom/android/camera/CaptureModule$HandlerExecutor;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8064
    iput-object p2, p0, Lcom/android/camera/CaptureModule$HandlerExecutor;->ihandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 0

    .line 8069
    iget-object p0, p0, Lcom/android/camera/CaptureModule$HandlerExecutor;->ihandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
