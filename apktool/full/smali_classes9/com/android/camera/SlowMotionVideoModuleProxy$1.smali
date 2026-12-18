.class Lcom/android/camera/SlowMotionVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "SlowMotionVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/SlowMotionVideoModuleProxy;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/SlowMotionVideoModuleProxy;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$1;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$1;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setQuickZoomTextVisibility(Z)V

    .line 112
    iget-object p0, p0, Lcom/android/camera/SlowMotionVideoModuleProxy$1;->this$0:Lcom/android/camera/SlowMotionVideoModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/SlowMotionVideoModuleProxy;->uninitVideoShutterButton()V

    return-void
.end method
