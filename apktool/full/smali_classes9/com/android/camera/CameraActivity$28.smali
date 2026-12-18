.class Lcom/android/camera/CameraActivity$28;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->keepScreenOnAwhile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 3710
    iput-object p1, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3713
    iget-object v0, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3717
    iget-object v0, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xd1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 3718
    iget-object v0, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setScreenDimLight(Z)V

    .line 3719
    iget-object v0, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x80

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 3722
    iget-object p0, p0, Lcom/android/camera/CameraActivity$28;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object p0

    const-wide/32 v2, 0x1d4c0

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method
