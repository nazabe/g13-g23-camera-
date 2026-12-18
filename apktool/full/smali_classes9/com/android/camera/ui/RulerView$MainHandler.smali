.class Lcom/android/camera/ui/RulerView$MainHandler;
.super Landroid/os/Handler;
.source "RulerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/RulerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/RulerView;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/RulerView;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/android/camera/ui/RulerView$MainHandler;->this$0:Lcom/android/camera/ui/RulerView;

    .line 115
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 119
    iget p0, p1, Landroid/os/Message;->what:I

    if-eqz p0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_quick_zoom_key"

    const-string v0, "on"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 122
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string p1, "pref_camera2_ruler_view_key"

    const-string v0, "off"

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :goto_0
    return-void
.end method
