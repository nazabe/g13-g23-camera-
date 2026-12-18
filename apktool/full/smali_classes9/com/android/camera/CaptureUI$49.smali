.class Lcom/android/camera/CaptureUI$49;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initSwitchCamera()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 2956
    iput-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2959
    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSwipeEnable()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    .line 2960
    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    .line 2961
    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x22

    if-eq p1, v0, :cond_0

    return-void

    .line 2962
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->writeXMLForWarmAwb()V

    .line 2963
    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->switchCamera()V

    .line 2964
    iget-object p1, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$2800(Lcom/android/camera/CaptureUI;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    const-string v0, "pref_camera2_id_key"

    invoke-virtual {p1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2965
    iget-object v0, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050046

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2966
    iget-object p0, p0, Lcom/android/camera/CaptureUI$49;->this$0:Lcom/android/camera/CaptureUI;

    const p1, 0x7f1201d1

    const-string v0, "gesture_switch_dialog_show"

    const v1, 0x7f1201d0

    invoke-virtual {p0, v1, p1, v0}, Lcom/android/camera/CaptureUI;->showModeFirstRunDialog(IILjava/lang/String;)V

    :cond_1
    return-void
.end method
