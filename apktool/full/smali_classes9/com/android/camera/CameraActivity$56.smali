.class Lcom/android/camera/CameraActivity$56;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->showLowBatteryDialog()V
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

    .line 5968
    iput-object p1, p0, Lcom/android/camera/CameraActivity$56;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 5971
    iget-object p1, p0, Lcom/android/camera/CameraActivity$56;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9400(Lcom/android/camera/CameraActivity;)Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 5972
    iget-object p0, p0, Lcom/android/camera/CameraActivity$56;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$9402(Lcom/android/camera/CameraActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method
