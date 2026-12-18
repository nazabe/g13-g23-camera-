.class Lcom/android/camera/CameraActivity$61;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->showDisableARDialog()V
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

    .line 6051
    iput-object p1, p0, Lcom/android/camera/CameraActivity$61;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 6054
    iget-object p1, p0, Lcom/android/camera/CameraActivity$61;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9600(Lcom/android/camera/CameraActivity;)V

    .line 6055
    iget-object p1, p0, Lcom/android/camera/CameraActivity$61;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9500(Lcom/android/camera/CameraActivity;)Landroid/app/AlertDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CameraActivity$61;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9500(Lcom/android/camera/CameraActivity;)Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 6056
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CameraActivity$61;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$9502(Lcom/android/camera/CameraActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method
