.class Lcom/android/camera/VideoModuleProxy$4$1;
.super Ljava/lang/Object;
.source "VideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/VideoModuleProxy$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/VideoModuleProxy$4;


# direct methods
.method constructor <init>(Lcom/android/camera/VideoModuleProxy$4;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/android/camera/VideoModuleProxy$4$1;->this$1:Lcom/android/camera/VideoModuleProxy$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 545
    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$4$1;->this$1:Lcom/android/camera/VideoModuleProxy$4;

    iget-object p0, p0, Lcom/android/camera/VideoModuleProxy$4;->this$0:Lcom/android/camera/VideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    return-void
.end method
