.class Lcom/android/camera/CameraActivity$3;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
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

    .line 813
    iput-object p1, p0, Lcom/android/camera/CameraActivity$3;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "CAM_Activity"

    const-string v0, "APSservice onServiceConnected"

    .line 816
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    iget-object p1, p0, Lcom/android/camera/CameraActivity$3;->this$0:Lcom/android/camera/CameraActivity;

    check-cast p2, Lcom/android/camera/APSService$LocalBinder;

    invoke-virtual {p2}, Lcom/android/camera/APSService$LocalBinder;->getService()Lcom/android/camera/APSService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/camera/CameraActivity;->access$1602(Lcom/android/camera/CameraActivity;Lcom/android/camera/APSService;)Lcom/android/camera/APSService;

    .line 818
    iget-object p0, p0, Lcom/android/camera/CameraActivity$3;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/APSService;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/camera/APSService;->setAPPBinded(Z)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "CAM_Activity"

    const-string v0, "APSservice onServiceDisconnected"

    .line 823
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    iget-object p1, p0, Lcom/android/camera/CameraActivity$3;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$1600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/APSService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 825
    iget-object p0, p0, Lcom/android/camera/CameraActivity$3;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$1602(Lcom/android/camera/CameraActivity;Lcom/android/camera/APSService;)Lcom/android/camera/APSService;

    :cond_0
    return-void
.end method
