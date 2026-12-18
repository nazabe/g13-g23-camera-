.class Lcom/android/camera/AnimationManager$2$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$2;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$2;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$2;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 415
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$300(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 416
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$300(Lcom/android/camera/AnimationManager;)Landroid/widget/ImageView;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 417
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    .line 418
    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x32

    if-ge v0, v1, :cond_0

    .line 419
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->showRecordingTimeWithoutDot()V

    goto :goto_0

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideRecordingTime()V

    .line 423
    :goto_0
    iget-object v0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    instance-of v0, v0, Lcom/android/camera/AutoPhotoModuleProxy;

    if-eqz v0, :cond_2

    .line 424
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v1, "pref_camera2_google_lens_available_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    iget-object v1, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v1, v1, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$500(Lcom/android/camera/AnimationManager;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    .line 426
    iget-object v1, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object v1, v1, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    check-cast v1, Lcom/android/camera/AutoPhotoModuleProxy;

    const-string v3, "on"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/camera/AutoPhotoModuleProxy;->setGoogleLensBtnVisible(Z)V

    .line 428
    :cond_1
    iget-object p0, p0, Lcom/android/camera/AnimationManager$2$1;->this$1:Lcom/android/camera/AnimationManager$2;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$2;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    check-cast p0, Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-virtual {p0, v2}, Lcom/android/camera/AutoPhotoModuleProxy;->setFilterBtnVisible(Z)V

    :cond_2
    return-void
.end method
