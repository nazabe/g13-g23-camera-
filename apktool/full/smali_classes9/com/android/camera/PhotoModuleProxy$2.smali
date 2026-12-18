.class Lcom/android/camera/PhotoModuleProxy$2;
.super Ljava/lang/Object;
.source "PhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/PhotoModuleProxy;->onShutterButtonClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/PhotoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/PhotoModuleProxy;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy$2;->this$0:Lcom/android/camera/PhotoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 343
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy$2;->this$0:Lcom/android/camera/PhotoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->keepScreenOnAwhile()V

    return-void
.end method
