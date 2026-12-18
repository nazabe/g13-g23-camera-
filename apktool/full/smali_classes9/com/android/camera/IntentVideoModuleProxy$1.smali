.class Lcom/android/camera/IntentVideoModuleProxy$1;
.super Ljava/lang/Object;
.source "IntentVideoModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/IntentVideoModuleProxy;->initPrivateUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/IntentVideoModuleProxy;

.field final synthetic val$inflator:Landroid/view/LayoutInflater;


# direct methods
.method constructor <init>(Lcom/android/camera/IntentVideoModuleProxy;Landroid/view/LayoutInflater;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iput-object p2, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->val$inflator:Landroid/view/LayoutInflater;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 75
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->val$inflator:Landroid/view/LayoutInflater;

    iget-object v1, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v1, v1, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    const v3, 0x7f0c00f0

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 76
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->val$inflator:Landroid/view/LayoutInflater;

    iget-object v1, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v1, v1, Lcom/android/camera/VideoModuleProxy;->mVideoRootView:Landroid/widget/FrameLayout;

    const v2, 0x7f0c00d5

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 78
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object v0, v0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getPrivateLayoutContainer()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f090194

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 82
    iget-object p0, p0, Lcom/android/camera/IntentVideoModuleProxy$1;->this$0:Lcom/android/camera/IntentVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0703f6

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 83
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x75

    .line 84
    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 85
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
