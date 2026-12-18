.class Lcom/android/camera/CameraActivity$35;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->requestPermissionDialog()V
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

    .line 4534
    iput-object p1, p0, Lcom/android/camera/CameraActivity$35;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 4537
    iget-object p1, p0, Lcom/android/camera/CameraActivity$35;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object p2

    const/16 v0, 0x64

    invoke-virtual {p1, p2, v0}, Lcom/android/camera/CameraActivity;->OpenAppSetting(Landroid/content/Context;I)V

    .line 4538
    iget-object p0, p0, Lcom/android/camera/CameraActivity$35;->this$0:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 4539
    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :cond_0
    return-void
.end method
