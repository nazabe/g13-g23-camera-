.class Lcom/android/camera/TimeLapsVideoModuleProxy$5;
.super Ljava/lang/Object;
.source "TimeLapsVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/TimeLapsVideoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/TimeLapsVideoModuleProxy;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$5;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 367
    iget-object p1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$5;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iget-boolean v0, p1, Lcom/android/camera/TimeLapsVideoModuleProxy;->showSeekBar:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 368
    iget-object p1, p1, Lcom/android/camera/TimeLapsVideoModuleProxy;->seekBarFrameLayout:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 369
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$5;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iput-boolean v2, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->showSeekBar:Z

    .line 370
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    goto :goto_0

    .line 372
    :cond_0
    iget-object p1, p1, Lcom/android/camera/TimeLapsVideoModuleProxy;->seekBarFrameLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 373
    iget-object p0, p0, Lcom/android/camera/TimeLapsVideoModuleProxy$5;->this$0:Lcom/android/camera/TimeLapsVideoModuleProxy;

    iput-boolean v1, p0, Lcom/android/camera/TimeLapsVideoModuleProxy;->showSeekBar:Z

    .line 374
    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/CaptureUI;->setZoomLayoutVisibility(Z)V

    :goto_0
    return-void
.end method
