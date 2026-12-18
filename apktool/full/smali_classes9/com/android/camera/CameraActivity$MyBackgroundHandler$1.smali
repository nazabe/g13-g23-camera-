.class Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity$MyBackgroundHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity$MyBackgroundHandler;)V
    .locals 0

    .line 2823
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 2826
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CHANGE_MODULE_PROXY_GETBLURIMAGE, mPreviewCover = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v1, v1, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", firstPreviewFrame = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v1, v1, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2827
    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v1

    iget v1, v1, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_Activity"

    .line 2826
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2828
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050038

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2829
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5500(Lcom/android/camera/CameraActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2830
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isShortCutIntent()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2831
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5600(Lcom/android/camera/CameraActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    .line 2832
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    iget v0, v0, Lcom/android/camera/CaptureUI;->firstPreviewFrame:I

    if-nez v0, :cond_1

    .line 2833
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/android/camera/CameraActivity;->access$5602(Lcom/android/camera/CameraActivity;Z)Z

    .line 2834
    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v4, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v4, :cond_0

    iget-object v2, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    iget v3, v0, Lcom/android/camera/CameraActivity;->mCurrentIndexForQuick:I

    .line 2835
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5400(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5700(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v6

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5800(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v7

    iget-object v0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object v0, v0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5900(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v8

    iget-object p0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler$1;->this$1:Lcom/android/camera/CameraActivity$MyBackgroundHandler;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$MyBackgroundHandler;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$6000(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v9

    .line 2834
    invoke-virtual/range {v2 .. v9}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    :cond_0
    const-string p0, "CHANGE_MODULE_PROXY_GETBLURIMAGE, anima done"

    .line 2836
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method
