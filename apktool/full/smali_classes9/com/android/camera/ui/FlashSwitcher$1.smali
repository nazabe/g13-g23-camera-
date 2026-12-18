.class Lcom/android/camera/ui/FlashSwitcher$1;
.super Ljava/lang/Object;
.source "FlashSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FlashSwitcher;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FlashSwitcher;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FlashSwitcher;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcom/android/camera/ui/FlashSwitcher$1;->this$0:Lcom/android/camera/ui/FlashSwitcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 307
    iget-object v0, p0, Lcom/android/camera/ui/FlashSwitcher$1;->this$0:Lcom/android/camera/ui/FlashSwitcher;

    invoke-static {v0}, Lcom/android/camera/ui/FlashSwitcher;->access$000(Lcom/android/camera/ui/FlashSwitcher;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getDisplayOrientation()I

    move-result v0

    add-int/lit16 v0, v0, -0xb4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x5a

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 308
    :goto_0
    iget-object v1, p0, Lcom/android/camera/ui/FlashSwitcher$1;->this$0:Lcom/android/camera/ui/FlashSwitcher;

    invoke-static {v1}, Lcom/android/camera/ui/FlashSwitcher;->access$000(Lcom/android/camera/ui/FlashSwitcher;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v3, 0x26

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lcom/android/camera/ui/FlashSwitcher$1;->this$0:Lcom/android/camera/ui/FlashSwitcher;

    .line 309
    invoke-static {v1}, Lcom/android/camera/ui/FlashSwitcher;->access$000(Lcom/android/camera/ui/FlashSwitcher;)Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v3

    if-eq v1, v3, :cond_1

    .line 310
    iget-object p0, p0, Lcom/android/camera/ui/FlashSwitcher$1;->this$0:Lcom/android/camera/ui/FlashSwitcher;

    invoke-static {p0}, Lcom/android/camera/ui/FlashSwitcher;->access$000(Lcom/android/camera/ui/FlashSwitcher;)Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    const v1, 0x7f12011d

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/CaptureModule;->showRotateToast(IIZ)V

    :cond_1
    return-void
.end method
