.class Lcom/android/camera/AutoPhotoModuleProxy$1;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 132
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->initUI()V

    .line 133
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v1}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 134
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_photo_face_beauty_control_key"

    invoke-virtual {v0, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v2, "manual"

    .line 135
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFaceBeautyBtnVisibility(Z)V

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setFilterBtnVisibility(Z)V

    .line 140
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 141
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v3, "pref_camera2_google_lens_available_key"

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "on"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 142
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {v3}, Lcom/android/camera/PhotoModuleProxy;->getCameraID()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setGoogleLensBtnVisibility(Z)V

    goto :goto_0

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/SeekBarControlUI;->setGoogleLensBtnVisibility(Z)V

    .line 147
    :goto_0
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/SeekBarControlUI;->getBeautySeekBar()Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v2}, Lcom/android/camera/AutoPhotoModuleProxy;->access$100(Lcom/android/camera/AutoPhotoModuleProxy;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 148
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 150
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 151
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 152
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerBackgroundPosition()V

    .line 153
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$1;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    return-void
.end method
