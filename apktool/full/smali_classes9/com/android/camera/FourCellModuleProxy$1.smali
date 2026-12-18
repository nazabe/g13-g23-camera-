.class Lcom/android/camera/FourCellModuleProxy$1;
.super Ljava/lang/Object;
.source "FourCellModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FourCellModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FourCellModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/FourCellModuleProxy;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/camera/FourCellModuleProxy$1;->this$0:Lcom/android/camera/FourCellModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/android/camera/FourCellModuleProxy$1;->this$0:Lcom/android/camera/FourCellModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 98
    iget-object p0, p0, Lcom/android/camera/FourCellModuleProxy$1;->this$0:Lcom/android/camera/FourCellModuleProxy;

    invoke-virtual {p0}, Lcom/android/camera/FourCellModuleProxy;->initNewUI()V

    return-void
.end method
