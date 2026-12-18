.class Lcom/android/camera/BackBokehModuleProxy$2;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/BackBokehModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/BackBokehModuleProxy;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 241
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->initUI()V

    .line 242
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->showBokehDialog()V

    .line 243
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFrontBokenBtnVisibility(Z)V

    .line 244
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f05000f

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 245
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {v2}, Lcom/android/camera/BackBokehModuleProxy;->getCameraID()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "manual"

    .line 247
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 249
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->getSeekBar()Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v2}, Lcom/android/camera/BackBokehModuleProxy;->access$100(Lcom/android/camera/BackBokehModuleProxy;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 250
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {p0}, Lcom/android/camera/BackBokehModuleProxy;->access$100(Lcom/android/camera/BackBokehModuleProxy;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "0"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    goto :goto_0

    .line 253
    :cond_0
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$2;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {p0}, Lcom/android/camera/BackBokehModuleProxy;->access$000(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    :cond_1
    :goto_0
    return-void
.end method
