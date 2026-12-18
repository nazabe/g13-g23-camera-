.class Lcom/android/camera/IntentVideoModuleProxy$3;
.super Ljava/lang/Object;
.source "IntentVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/IntentVideoModuleProxy;->onVideoRecordingStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/IntentVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/IntentVideoModuleProxy;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 230
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 232
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/VideoModuleProxy;->mPauseButton:Lcom/android/camera/PauseButton;

    invoke-virtual {v0, v1}, Lcom/android/camera/PauseButton;->setPaused(Z)V

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/VideoModuleProxy;->mVideoSnapshot:Lcom/android/camera/ui/RotateImageView;

    if-eqz v0, :cond_1

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 236
    iget-object p0, p0, Lcom/android/camera/IntentVideoModuleProxy$3;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, v1}, Lcom/android/camera/CameraActivity;->setBottomBlockVisible(Z)V

    return-void
.end method
