.class Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;
.super Landroid/os/AsyncTask;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShowModuleSwitchTask"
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

    .line 3019
    iput-object p1, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 9

    .line 3022
    iget-object p1, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v0, p1, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getTextureViewContent()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/AnimationManager;->getBlurBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 3023
    iget-object v0, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v1, v0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$1700(Lcom/android/camera/CameraActivity;)I

    move-result v2

    iget-object v0, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-object v3, v0, Lcom/android/camera/CameraActivity;->mPreviewCover:Landroid/widget/ImageView;

    .line 3024
    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5700(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v5

    iget-object v0, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5800(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v6

    iget-object v0, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$5900(Lcom/android/camera/CameraActivity;)Landroid/view/View;

    move-result-object v7

    iget-object p0, p0, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v8

    move-object v4, p1

    .line 3023
    invoke-virtual/range {v1 .. v8}, Lcom/android/camera/AnimationManager;->startModuleSwitchAnimation2(ILandroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 3019
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 3019
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$ShowModuleSwitchTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
