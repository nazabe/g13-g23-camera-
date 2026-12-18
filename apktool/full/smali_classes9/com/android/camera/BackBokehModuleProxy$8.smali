.class Lcom/android/camera/BackBokehModuleProxy$8;
.super Ljava/lang/Object;
.source "BackBokehModuleProxy.java"

# interfaces
.implements Lcom/android/camera/CaptureModule$PreviewDataListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/BackBokehModuleProxy;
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

    .line 577
    iput-object p1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageAvailable(Landroid/media/ImageReader;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onPreviewData([B)V
    .locals 4

    const-string v0, "CAM_BackBokeh"

    if-nez p1, :cond_0

    const-string p0, "data is null "

    .line 581
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 584
    :cond_0
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    const/16 v2, 0xc

    if-eq v1, v2, :cond_1

    const-string p0, "current mode not = MODULE_PROXY_PHOTO_BACK_BOKEH "

    .line 585
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 588
    :cond_1
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget v1, v1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraState()I

    move-result v1

    if-nez v1, :cond_2

    .line 589
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget v3, v1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    add-int/2addr v3, v2

    iput v3, v1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    .line 590
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSurfaceUpdated frameNum = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v3, v3, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v3

    iget v3, v3, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget v1, v1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCameraState()I

    move-result v1

    if-nez v1, :cond_2

    .line 592
    iget-object v1, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    iget-object v1, v1, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/BackBokehModuleProxy$8$1;

    invoke-direct {v2, p0}, Lcom/android/camera/BackBokehModuleProxy$8$1;-><init>(Lcom/android/camera/BackBokehModuleProxy$8;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 600
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreviewData length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    iget-object v0, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {v0}, Lcom/android/camera/BackBokehModuleProxy;->access$200(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/singleblur/SingleBlurRender;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/android/camera/BackBokehModuleProxy$8;->this$0:Lcom/android/camera/BackBokehModuleProxy;

    invoke-static {p0}, Lcom/android/camera/BackBokehModuleProxy;->access$200(Lcom/android/camera/BackBokehModuleProxy;)Lcom/android/camera/singleblur/SingleBlurRender;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/singleblur/SingleBlurRender;->setFrameDataCallback([B)V

    :cond_3
    return-void
.end method
