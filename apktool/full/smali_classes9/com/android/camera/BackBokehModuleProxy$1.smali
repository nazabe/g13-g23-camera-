.class Lcom/android/camera/BackBokehModuleProxy$1;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/BackBokehModuleProxy;->initPrivateUI()V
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

    .line 205
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$1;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 208
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$1;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 209
    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$1;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/BackBokehModuleProxy;->initNewUI()V

    return-void
.end method
