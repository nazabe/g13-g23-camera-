.class Lcom/android/camera/CaptureModule$56;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->openCamera()V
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

    .line 6448
    iput-object p1, p0, Lcom/android/camera/CaptureModule$56;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 6451
    iget-object v0, p0, Lcom/android/camera/CaptureModule$56;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$4000(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 6452
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$56;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$3500(Lcom/android/camera/CaptureModule;)I

    move-result v0

    const/4 v1, -0x5

    if-ne v0, v1, :cond_1

    .line 6453
    iget-object p0, p0, Lcom/android/camera/CaptureModule$56;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    :cond_1
    return-void
.end method
