.class Lcom/android/camera/CaptureModule$79$2;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$79;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$79;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$79;)V
    .locals 0

    .line 8804
    iput-object p1, p0, Lcom/android/camera/CaptureModule$79$2;->this$1:Lcom/android/camera/CaptureModule$79;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 8807
    iget-object p0, p0, Lcom/android/camera/CaptureModule$79$2;->this$1:Lcom/android/camera/CaptureModule$79;

    iget-object p0, p0, Lcom/android/camera/CaptureModule$79;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->enableShutter(Z)V

    return-void
.end method
