.class Lcom/android/camera/CameraActivity$ShowBlurTask;
.super Landroid/os/AsyncTask;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShowBlurTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method private constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 3002
    iput-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/CameraActivity$1;)V
    .locals 0

    .line 3002
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity$ShowBlurTask;-><init>(Lcom/android/camera/CameraActivity;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 0

    .line 3005
    iget-object p0, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0}, Lcom/android/camera/AnimationManager;->readPreviewFile()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 3002
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$ShowBlurTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 7

    .line 3011
    iget-object v0, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 3013
    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, p1, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f050038

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3014
    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, p1, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v1

    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v2, p1, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    .line 3015
    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v3

    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$5700(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v4

    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$5800(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v5

    iget-object p0, p0, Lcom/android/camera/CameraActivity$ShowBlurTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$5900(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v6

    .line 3014
    invoke-virtual/range {v0 .. v6}, Lcom/android/camera/AnimationManager;->showFirstPreviewAnimation(ILandroid/widget/ImageView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 3002
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$ShowBlurTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
