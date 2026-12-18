.class Lcom/android/camera/PhotoModuleProxy$1;
.super Ljava/lang/Object;
.source "PhotoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/PhotoModuleProxy;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/PhotoModuleProxy;

.field final synthetic val$pauseBtnPlay:Landroid/widget/ImageButton;

.field final synthetic val$shutter:Lcom/android/camera/ui/RotateImageView;

.field final synthetic val$videoBtnPlay:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Lcom/android/camera/PhotoModuleProxy;Lcom/android/camera/ui/RotateImageView;Landroid/widget/ImageButton;Landroid/widget/ImageButton;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/android/camera/PhotoModuleProxy$1;->this$0:Lcom/android/camera/PhotoModuleProxy;

    iput-object p2, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$shutter:Lcom/android/camera/ui/RotateImageView;

    iput-object p3, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$videoBtnPlay:Landroid/widget/ImageButton;

    iput-object p4, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$pauseBtnPlay:Landroid/widget/ImageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy$1;->this$0:Lcom/android/camera/PhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/SettingsManager;->isSupportZoom()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->enableZoom(Z)V

    .line 113
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy$1;->this$0:Lcom/android/camera/PhotoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isFrontSoftLight()Z

    move-result v0

    if-nez v0, :cond_3

    .line 114
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$shutter:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_0

    const v1, 0x7f0800a1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$shutter:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 116
    :cond_1
    iget-object v0, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$videoBtnPlay:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 117
    :cond_2
    iget-object p0, p0, Lcom/android/camera/PhotoModuleProxy$1;->val$pauseBtnPlay:Landroid/widget/ImageButton;

    if-eqz p0, :cond_3

    invoke-virtual {p0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    :cond_3
    return-void
.end method
