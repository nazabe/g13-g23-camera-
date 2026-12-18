.class Lcom/android/camera/CaptureModule$82;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->onVideoButtonClick()V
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

    .line 9366
    iput-object p1, p0, Lcom/android/camera/CaptureModule$82;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 9369
    iget-object v0, p0, Lcom/android/camera/CaptureModule$82;->this$0:Lcom/android/camera/CaptureModule;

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

    .line 9370
    :goto_0
    iget-object v1, p0, Lcom/android/camera/CaptureModule$82;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v3, 0x26

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lcom/android/camera/CaptureModule$82;->this$0:Lcom/android/camera/CaptureModule;

    .line 9371
    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v3

    if-eq v1, v3, :cond_1

    .line 9372
    iget-object p0, p0, Lcom/android/camera/CaptureModule$82;->this$0:Lcom/android/camera/CaptureModule;

    const v1, 0x7f12011d

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    :cond_1
    return-void
.end method
