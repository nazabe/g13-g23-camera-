.class Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->onDataAvailable([BLcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1498
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

    iput-object p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1501
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;->this$1:Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;

    iget-object v0, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$MorphoPanoramaResultCallback$1;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, p0}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V

    return-void
.end method
