.class Lcom/android/camera/CameraActivity$18;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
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

    .line 2565
    iput-object p1, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "mOnCreateSettingsManagerInit +"

    const-string v1, "CAM_Activity"

    .line 2568
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2569
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2570
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->destroyInstance()V

    .line 2571
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSecretCamera()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/Storage;->init(Landroid/content/Context;Z)V

    .line 2572
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 2573
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/camera/CameraActivity;->access$1002(Lcom/android/camera/CameraActivity;Lcom/android/camera/SettingsManager;)Lcom/android/camera/SettingsManager;

    .line 2574
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->init()V

    .line 2575
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/android/camera/CameraActivity;->access$4402(Lcom/android/camera/CameraActivity;Z)Z

    .line 2576
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4500(Lcom/android/camera/CameraActivity;)Lcom/android/camera/util/Counter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/util/Counter;->count()V

    .line 2577
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_wide_angle_state_key"

    const-string v3, "off"

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2578
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera2_filter_mode_key"

    const-string v3, "-1"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 2579
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v3, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 2580
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    const/4 v5, 0x5

    invoke-virtual {v0, v2, v3, v5}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v0, "mOnCreateSettingsManagerInit -"

    .line 2581
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2583
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4600(Lcom/android/camera/CameraActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    .line 2584
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ai_camera_ar"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    .line 2585
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ai_camera_ocr"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2586
    iget-object v0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->requestOpenCamera()V

    .line 2587
    :cond_1
    iget-object p0, p0, Lcom/android/camera/CameraActivity$18;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->registerSettingsManagerListener()V

    return-void
.end method
