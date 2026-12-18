.class Lcom/android/camera/AutoPhotoModuleProxy$4;
.super Ljava/lang/Object;
.source "AutoPhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AutoPhotoModuleProxy;->setSeekBarControlUIVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AutoPhotoModuleProxy;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/AutoPhotoModuleProxy;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 409
    iput-object p1, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iput-boolean p2, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 412
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    invoke-static {v0}, Lcom/android/camera/AutoPhotoModuleProxy;->access$000(Lcom/android/camera/AutoPhotoModuleProxy;)Lcom/android/camera/ui/SeekBarControlUI;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->val$visible:Z

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SeekBarControlUI;->setSeekBarControlVisibility(Z)V

    .line 413
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->val$visible:Z

    if-nez v0, :cond_1

    .line 415
    iget-object v0, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->initZoomViewPosition()V

    .line 416
    iget-object p0, p0, Lcom/android/camera/AutoPhotoModuleProxy$4;->this$0:Lcom/android/camera/AutoPhotoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->initRulerViewPosition()V

    :cond_1
    return-void
.end method
