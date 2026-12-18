.class Lcom/android/camera/AutoVideoModuleProxy$4;
.super Ljava/lang/Object;
.source "AutoVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoVideoModuleProxy;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/AutoVideoModuleProxy;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/android/camera/AutoVideoModuleProxy$4;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$4;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 295
    iget-object v0, p0, Lcom/android/camera/AutoVideoModuleProxy$4;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    .line 296
    iget-object p0, p0, Lcom/android/camera/AutoVideoModuleProxy$4;->this$0:Lcom/android/camera/AutoVideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/AutoVideoModuleProxy;->uninitVideoShutterButton()V

    return-void
.end method
