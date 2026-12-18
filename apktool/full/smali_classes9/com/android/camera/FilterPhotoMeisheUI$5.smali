.class Lcom/android/camera/FilterPhotoMeisheUI$5;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Lcom/android/camera/meishecam/GLRenderer$OnMEISHEGLSurfaceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI;->setContentContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheUI;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameAvailable()V
    .locals 2

    const-string v0, "CAM_FilterPhotoMeisheUI"

    const-string v1, "[MEISHE_FILTER_COMMON]_hidePreviewBlurWidthAnim()"

    .line 291
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/AnimationManager;->hidePreviewBlurWidthAnim()V

    .line 293
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    iget-object v0, v0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 294
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAPSService()Lcom/android/camera/APSService;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 296
    invoke-virtual {p0}, Lcom/android/camera/APSService;->initAlgor()V

    :cond_0
    return-void
.end method

.method public onSurfaceChanged(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 279
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheUI;->access$000(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance v0, Lcom/android/camera/FilterPhotoMeisheUI$5$1;

    invoke-direct {v0, p0}, Lcom/android/camera/FilterPhotoMeisheUI$5$1;-><init>(Lcom/android/camera/FilterPhotoMeisheUI$5;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSurfaceCreated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$5;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$100(Lcom/android/camera/FilterPhotoMeisheUI;)V

    return-void
.end method

.method public onSurfaceUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    return-void
.end method
