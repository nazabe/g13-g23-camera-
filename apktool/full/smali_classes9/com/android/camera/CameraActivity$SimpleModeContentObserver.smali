.class Lcom/android/camera/CameraActivity$SimpleModeContentObserver;
.super Landroid/database/ContentObserver;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleModeContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 6096
    iput-object p1, p0, Lcom/android/camera/CameraActivity$SimpleModeContentObserver;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    .line 6097
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    const-string p1, "CAM_Activity"

    const-string v0, "simple_mode onChange finish activity"

    .line 6102
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6103
    iget-object p0, p0, Lcom/android/camera/CameraActivity$SimpleModeContentObserver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method
