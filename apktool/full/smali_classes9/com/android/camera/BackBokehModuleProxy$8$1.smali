.class Lcom/android/camera/BackBokehModuleProxy$8$1;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy$8;->onPreviewData([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/BackBokehModuleProxy$8;


# direct methods
.method constructor <init>(Lcom/android/camera/BackBokehModuleProxy$8;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$8$1;->this$1:Lcom/android/camera/BackBokehModuleProxy$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 595
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$8$1;->this$1:Lcom/android/camera/BackBokehModuleProxy$8;

    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    return-void
.end method
