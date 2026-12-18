.class Lcom/android/camera/CameraActivity$51;
.super Landroid/content/BroadcastReceiver;
.source "CameraActivity.java"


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

    .line 5848
    iput-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    const-string p1, "temperature"

    const/4 v0, -0x1

    .line 5852
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 5853
    div-int/lit8 p1, p1, 0xa

    const-string v1, "debug.camera.two"

    const/16 v2, 0x38

    .line 5854
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "debug.camera.one"

    const/16 v3, 0x31

    .line 5855
    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "level"

    .line 5856
    invoke-virtual {p2, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "scale"

    .line 5857
    invoke-virtual {p2, v4, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "status"

    .line 5859
    invoke-virtual {p2, v5, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ltz v3, :cond_0

    if-lez v4, :cond_0

    mul-int/lit8 v0, v3, 0x64

    .line 5862
    div-int/2addr v0, v4

    .line 5864
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tempC = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", level1 = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", level2 = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CAM_Activity"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5865
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[VisionBattery][onReceive()]===>rawlevel = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " scale = "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " level = "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "charge Status"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5866
    iget-object v3, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/android/camera/CameraActivity;->access$9002(Lcom/android/camera/CameraActivity;Z)Z

    const/4 v3, 0x2

    const/4 v5, 0x1

    if-ne p2, v3, :cond_1

    move p2, v5

    goto :goto_0

    :cond_1
    move p2, v4

    :goto_0
    const/16 v6, 0xf

    if-gt v0, v6, :cond_2

    if-nez p2, :cond_2

    .line 5869
    iget-object p2, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p2, v5}, Lcom/android/camera/CameraActivity;->access$9002(Lcom/android/camera/CameraActivity;Z)Z

    .line 5870
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/SettingsManager;->disAbleFlashWhenLowBattery()V

    :cond_2
    if-le p1, v1, :cond_4

    .line 5874
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9100(Lcom/android/camera/CameraActivity;)I

    move-result p1

    if-eq p1, v3, :cond_8

    .line 5875
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p1

    if-nez p1, :cond_3

    .line 5876
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1, v3}, Lcom/android/camera/CameraActivity;->access$9102(Lcom/android/camera/CameraActivity;I)I

    .line 5877
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p0, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onBatteryTemperatureChange()V

    goto :goto_1

    .line 5879
    :cond_3
    iget-object p0, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, v3}, Lcom/android/camera/CameraActivity;->access$9102(Lcom/android/camera/CameraActivity;I)I

    goto :goto_1

    :cond_4
    if-le p1, v2, :cond_6

    .line 5884
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9100(Lcom/android/camera/CameraActivity;)I

    move-result p1

    if-eq p1, v5, :cond_8

    .line 5885
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result p1

    if-nez p1, :cond_5

    .line 5886
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1, v5}, Lcom/android/camera/CameraActivity;->access$9102(Lcom/android/camera/CameraActivity;I)I

    .line 5887
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p0, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->onBatteryTemperatureChange()V

    goto :goto_1

    .line 5889
    :cond_5
    iget-object p0, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, v5}, Lcom/android/camera/CameraActivity;->access$9102(Lcom/android/camera/CameraActivity;I)I

    goto :goto_1

    .line 5893
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$9100(Lcom/android/camera/CameraActivity;)I

    move-result p1

    if-eqz p1, :cond_8

    .line 5894
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1, v4}, Lcom/android/camera/CameraActivity;->access$9102(Lcom/android/camera/CameraActivity;I)I

    .line 5895
    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->onBatteryTemperatureChange()V

    .line 5896
    :cond_7
    iget-object p0, p0, Lcom/android/camera/CameraActivity$51;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$9200(Lcom/android/camera/CameraActivity;)V

    :cond_8
    :goto_1
    return-void
.end method
