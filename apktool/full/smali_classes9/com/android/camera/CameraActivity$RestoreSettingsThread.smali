.class Lcom/android/camera/CameraActivity$RestoreSettingsThread;
.super Ljava/lang/Thread;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RestoreSettingsThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method private constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 2770
    iput-object p1, p0, Lcom/android/camera/CameraActivity$RestoreSettingsThread;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$1;)V
    .locals 0

    .line 2770
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity$RestoreSettingsThread;-><init>(Lcom/android/camera/CameraActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 2774
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->restoreSettings()V

    return-void
.end method
