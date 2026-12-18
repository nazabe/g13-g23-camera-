.class Lcom/android/camera/ui/SpecialCameraPopup$6;
.super Ljava/lang/Object;
.source "SpecialCameraPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->addModeIcon()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SpecialCameraPopup;

.field final synthetic val$mModeIndex:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 753
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    iput p2, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->val$mModeIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 757
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 758
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_quick_zoom_key"

    const-string v1, "on"

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 759
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->showsPopup()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 760
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$300(Lcom/android/camera/ui/SpecialCameraPopup;)V

    .line 762
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    iget v0, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->val$mModeIndex:I

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/SpecialCameraPopup;->setCurrentModuleChecked(I)V

    .line 763
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->hideBottomWholeUI(Z)V

    .line 764
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCameraUI()Lcom/android/camera/CameraUI;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraUI;->setTopBarVisible(Z)V

    .line 765
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableSwipe(Z)V

    .line 766
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->enableCameraSwitch(Z)V

    .line 768
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    .line 769
    invoke-static {v0}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    const-string v1, "pref_camera2_filter_mode_key"

    const-string v2, "-1"

    .line 768
    invoke-virtual {p1, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 770
    iget-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-static {p1}, Lcom/android/camera/ui/SpecialCameraPopup;->access$000(Lcom/android/camera/ui/SpecialCameraPopup;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$6;->val$mModeIndex:I

    invoke-virtual {p1, p0}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :cond_1
    return-void
.end method
