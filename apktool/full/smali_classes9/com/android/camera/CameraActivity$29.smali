.class Lcom/android/camera/CameraActivity$29;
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

    .line 3850
    iput-object p1, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "mOnResumeTask1 +"

    const-string v1, "CAM_Activity"

    .line 3853
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3854
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/SettingsManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v2}, Lcom/android/camera/CameraActivity;->access$1000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v2, v3}, Lcom/android/camera/SettingsManager;->replaceInstance(Lcom/android/camera/SettingsManager;Lcom/android/camera/CameraActivity;)V

    .line 3856
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Camera"

    const-string v3, "Foregrounded"

    .line 3855
    invoke-static {v2, v3, v0}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3857
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6300(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6300(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/data/LocalMediaObserver;->setActivityPaused(Z)V

    .line 3858
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6400(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6400(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalMediaObserver;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/camera/data/LocalMediaObserver;->setActivityPaused(Z)V

    :cond_2
    const-string v0, "mOnResumeTask1 -"

    .line 3859
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "mOnResumeTask1-1 +"

    .line 3860
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3862
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/hardware/SensorPrivacyManager;->getInstance(Landroid/content/Context;)Landroid/hardware/SensorPrivacyManager;

    move-result-object v0

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v0, :cond_3

    .line 3863
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/hardware/SensorPrivacyManager;->getInstance(Landroid/content/Context;)Landroid/hardware/SensorPrivacyManager;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/hardware/SensorPrivacyManager;->supportsSensorToggle(II)Z

    move-result v0

    .line 3865
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/hardware/SensorPrivacyManager;->getInstance(Landroid/content/Context;)Landroid/hardware/SensorPrivacyManager;

    move-result-object v5

    invoke-virtual {v5, v4, v4}, Landroid/hardware/SensorPrivacyManager;->supportsSensorToggle(II)Z

    move-result v5

    .line 3867
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mOnResumeTask, isEnableSw = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isEnableHw = "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3869
    :cond_3
    new-instance v0, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 3871
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$6500(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 3873
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v5, "com.hmct.screen.record.action.voice.camera.shot"

    .line 3874
    invoke-virtual {v0, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 3876
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$6600(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 3878
    new-instance v0, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.HEADSET_PLUG"

    invoke-direct {v0, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 3880
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$6700(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 3883
    new-instance v0, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 3884
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$6800(Lcom/android/camera/CameraActivity;)Landroid/content/BroadcastReceiver;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 3887
    invoke-static {}, Lcom/android/camera/Storage;->initStorageDir()V

    const-string v0, "send the turn off Flashlight broadcast"

    .line 3888
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3892
    new-instance v0, Landroid/content/Intent;

    const-string v5, "com.motorola.odm.camera3.action.CLOSE_FLASHLIGHT"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "camera_led"

    .line 3893
    invoke-virtual {v0, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3894
    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 3896
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    new-instance v5, Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {v5, v6, v6}, Lcom/android/camera/CameraActivity$MyOrientationEventListener;-><init>(Lcom/android/camera/CameraActivity;Landroid/content/Context;)V

    invoke-static {v0, v5}, Lcom/android/camera/CameraActivity;->access$6902(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$MyOrientationEventListener;)Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    .line 3897
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$6900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CameraActivity$MyOrientationEventListener;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    .line 3899
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    const-string v5, "sensor"

    invoke-virtual {v0, v5}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/SensorManager;

    invoke-static {v0, v5}, Lcom/android/camera/CameraActivity;->access$7002(Lcom/android/camera/CameraActivity;Landroid/hardware/SensorManager;)Landroid/hardware/SensorManager;

    .line 3900
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/camera/CameraActivity;->access$7102(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;

    .line 3901
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/camera/CameraActivity;->access$7202(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;

    .line 3902
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v5

    const v6, 0x1004a

    invoke-virtual {v5, v6, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/camera/CameraActivity;->access$7302(Lcom/android/camera/CameraActivity;Landroid/hardware/Sensor;)Landroid/hardware/Sensor;

    .line 3903
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$7400(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorEventListener;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$7100(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 3904
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$7400(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorEventListener;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$7200(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 3905
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7000(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v5, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v5}, Lcom/android/camera/CameraActivity;->access$7400(Lcom/android/camera/CameraActivity;)Landroid/hardware/SensorEventListener;

    move-result-object v5

    iget-object v6, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v6}, Lcom/android/camera/CameraActivity;->access$7300(Lcom/android/camera/CameraActivity;)Landroid/hardware/Sensor;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 3906
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$700(Lcom/android/camera/CameraActivity;)[F

    move-result-object v0

    const/4 v5, 0x0

    aput v5, v0, v2

    .line 3907
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$700(Lcom/android/camera/CameraActivity;)[F

    move-result-object v0

    aput v5, v0, v3

    .line 3908
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$700(Lcom/android/camera/CameraActivity;)[F

    move-result-object v0

    aput v5, v0, v4

    .line 3909
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0, v2}, Lcom/android/camera/CameraActivity;->access$602(Lcom/android/camera/CameraActivity;Z)Z

    .line 3910
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7500(Lcom/android/camera/CameraActivity;)V

    .line 3911
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isLowBatteryStatus()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$7600(Lcom/android/camera/CameraActivity;)I

    move-result v0

    if-ne v0, v3, :cond_4

    .line 3912
    iget-object v0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/CameraActivity$29$1;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$29$1;-><init>(Lcom/android/camera/CameraActivity$29;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3925
    :cond_4
    iget-object p0, p0, Lcom/android/camera/CameraActivity$29;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$7800(Lcom/android/camera/CameraActivity;)V

    const-string p0, "mOnResumeTask1-1 -"

    .line 3926
    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
