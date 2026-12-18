.class Lcom/android/camera/CaptureModule$9;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->detectASDScene(Landroid/hardware/camera2/CaptureResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 1506
    iput-object p1, p0, Lcom/android/camera/CaptureModule$9;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1508
    iget-object v0, p0, Lcom/android/camera/CaptureModule$9;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/android/camera/CaptureUI;->showASDLabel(IZ)V

    .line 1509
    iget-object p0, p0, Lcom/android/camera/CaptureModule$9;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0, v1}, Lcom/android/camera/CaptureModule;->access$1902(Lcom/android/camera/CaptureModule;I)I

    return-void
.end method
