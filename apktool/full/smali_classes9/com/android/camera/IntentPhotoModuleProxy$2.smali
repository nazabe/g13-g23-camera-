.class Lcom/android/camera/IntentPhotoModuleProxy$2;
.super Ljava/lang/Object;
.source "IntentPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/IntentPhotoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/IntentPhotoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/IntentPhotoModuleProxy;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/android/camera/IntentPhotoModuleProxy$2;->this$0:Lcom/android/camera/IntentPhotoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 82
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "on"

    goto :goto_0

    :cond_0
    const-string v0, "off"

    :goto_0
    const-string v1, "pref_camera2_quick_zoom_key"

    invoke-virtual {p0, v1, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
