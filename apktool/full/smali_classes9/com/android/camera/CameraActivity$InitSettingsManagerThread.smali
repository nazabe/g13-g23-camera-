.class Lcom/android/camera/CameraActivity$InitSettingsManagerThread;
.super Ljava/lang/Thread;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitSettingsManagerThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method private constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 2761
    iput-object p1, p0, Lcom/android/camera/CameraActivity$InitSettingsManagerThread;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2764
    iget-object v0, p0, Lcom/android/camera/CameraActivity$InitSettingsManagerThread;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 2765
    iget-object p0, p0, Lcom/android/camera/CameraActivity$InitSettingsManagerThread;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/camera/CameraActivity;->access$1002(Lcom/android/camera/CameraActivity;Lcom/android/camera/SettingsManager;)Lcom/android/camera/SettingsManager;

    .line 2766
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->init()V

    return-void
.end method
