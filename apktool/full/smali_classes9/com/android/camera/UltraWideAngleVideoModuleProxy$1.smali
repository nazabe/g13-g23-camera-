.class Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "UltraWideAngleVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/UltraWideAngleVideoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/UltraWideAngleVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/UltraWideAngleVideoModuleProxy;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;->this$0:Lcom/android/camera/UltraWideAngleVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 192
    iget-object p1, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;->this$0:Lcom/android/camera/UltraWideAngleVideoModuleProxy;

    iget-object p1, p1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isVideoSnapDisable()Z

    move-result p1

    if-nez p1, :cond_0

    .line 193
    iget-object p0, p0, Lcom/android/camera/UltraWideAngleVideoModuleProxy$1;->this$0:Lcom/android/camera/UltraWideAngleVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->captureVideoSnapshot()V

    :cond_0
    return-void
.end method
