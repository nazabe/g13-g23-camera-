.class Lcom/android/camera/VideoModuleProxy$1;
.super Ljava/lang/Object;
.source "VideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/VideoModuleProxy;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/VideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/VideoModuleProxy;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/android/camera/VideoModuleProxy$1;->this$0:Lcom/android/camera/VideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$1;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->hideRecordingTime()V

    return-void
.end method
