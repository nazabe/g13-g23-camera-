.class Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;
.super Landroid/os/Handler;
.source "PostProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/PostProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProcessorHandler"
.end annotation


# instance fields
.field isRunning:Z

.field final synthetic this$0:Lcom/android/camera/imageprocessor/PostProcessor;


# direct methods
.method public constructor <init>(Lcom/android/camera/imageprocessor/PostProcessor;Landroid/os/Looper;)V
    .locals 0

    .line 826
    iput-object p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->this$0:Lcom/android/camera/imageprocessor/PostProcessor;

    .line 827
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x1

    .line 828
    iput-boolean p1, p0, Lcom/android/camera/imageprocessor/PostProcessor$ProcessorHandler;->isRunning:Z

    return-void
.end method


# virtual methods
.method public setInActive()V
    .locals 0

    .line 0
    return-void
.end method
