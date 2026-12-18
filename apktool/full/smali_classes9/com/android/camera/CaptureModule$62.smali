.class Lcom/android/camera/CaptureModule$62;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->showFingerGestureDialog()V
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

    .line 7037
    iput-object p1, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 7040
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 7041
    iget-object p1, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 7042
    iget-object p1, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    .line 7043
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getSpecialCameraPopup()Lcom/android/camera/ui/SpecialCameraPopup;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/camera/ui/SpecialCameraPopup;->mShowingTabEdit:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    .line 7044
    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->isSettingPopupShow()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    return-void

    .line 7048
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CaptureModule$62;->this$0:Lcom/android/camera/CaptureModule;

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onShutterButtonClick()V

    return-void
.end method
