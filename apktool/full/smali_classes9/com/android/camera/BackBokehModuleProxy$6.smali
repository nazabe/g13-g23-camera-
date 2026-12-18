.class Lcom/android/camera/BackBokehModuleProxy$6;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/BackBokehModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/BackBokehModuleProxy;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$6;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$6;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->hideRelightCover()V

    .line 540
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$6;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->closeBokehDialog()V

    return-void
.end method
