.class public Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResetBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 948
    iput-object p1, p0, Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 951
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RESET_BROADCAST"

    if-ne p1, p2, :cond_0

    .line 952
    iget-object p1, p0, Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    instance-of p1, p1, Lcom/android/camera/ManualPhotoModuleProxy;

    if-eqz p1, :cond_0

    .line 953
    iget-object p0, p0, Lcom/android/camera/CameraActivity$ResetBroadcastReceiver;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ManualPhotoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoModuleProxy;->getManualPhotoUI()Lcom/android/camera/ManualPhotoUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->resetFunction()V

    :cond_0
    return-void
.end method
