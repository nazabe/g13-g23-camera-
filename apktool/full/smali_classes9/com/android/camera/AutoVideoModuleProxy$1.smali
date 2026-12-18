.class Lcom/android/camera/AutoVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "AutoVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoVideoModuleProxy;->initBeautyVideoUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/AutoVideoModuleProxy;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 78
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->initUI()V

    .line 79
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_video_face_beauty_control_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "manual"

    .line 80
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 82
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->getBeautySeekBar()Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v2}, Lcom/android/camera/AutoVideoModuleProxy;->access$100(Lcom/android/camera/AutoVideoModuleProxy;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 83
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 84
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoVideoModuleProxy;->access$000(Lcom/android/camera/AutoVideoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-static {v2}, Lcom/android/camera/AutoVideoModuleProxy;->access$100(Lcom/android/camera/AutoVideoModuleProxy;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnBackground(Z)V

    .line 87
    :cond_0
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy$1;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    return-void
.end method
