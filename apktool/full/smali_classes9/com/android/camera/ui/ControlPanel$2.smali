.class Lcom/android/camera/ui/ControlPanel$2;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ControlPanel;-><init>(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$2;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 109
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$2;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const-class v1, Lcom/android/camera/motosetting/setting/SettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 110
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$2;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->setStartSettingsActivityStatus()V

    .line 111
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$2;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    const-string v1, "secure_camera"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 112
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$2;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p0}, Lcom/android/camera/ui/ControlPanel;->access$100(Lcom/android/camera/ui/ControlPanel;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
