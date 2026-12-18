.class Lcom/android/camera/CaptureModule$88;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onShutterButtonClick()V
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

    .line 9643
    iput-object p1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 9646
    iget-object v0, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1700(Lcom/android/camera/CaptureModule;)I

    move-result v0

    add-int/lit16 v0, v0, -0xb4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x5a

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 9647
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    .line 9648
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    .line 9649
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    .line 9650
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v3, 0xe

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    .line 9651
    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v3, 0x9

    if-ne v1, v3, :cond_2

    .line 9652
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$88;->this$0:Lcom/android/camera/CaptureModule;

    const v1, 0x7f12011d

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    :cond_2
    return-void
.end method
