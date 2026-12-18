.class Lcom/android/camera/CaptureUI$58;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->initializeControlByIntent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 3380
    iput-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3383
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->updateTryViewLastImageState(Z)V

    .line 3384
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    .line 3385
    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$3400(Lcom/android/camera/CaptureUI;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    invoke-static {}, Lcom/android/camera/photos/PhotosUtils;->isSupportGooglePhotosApi()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3386
    :cond_1
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->gotoGallery()V

    .line 3387
    iget-object p0, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-virtual {p0, v0}, Lcom/android/camera/CaptureUI;->updateTryViewLastImageState(Z)V

    goto :goto_0

    .line 3388
    :cond_2
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/camera/CaptureModule;->mNeedShowThumbnailBlur:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result p1

    if-nez p1, :cond_3

    .line 3390
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->startThumbnailPreviewAnimation()V

    .line 3391
    iget-object p1, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$2900(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraUI;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraUI;->setPreLineVisible(Z)V

    .line 3392
    iget-object p0, p0, Lcom/android/camera/CaptureUI$58;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    iput-boolean v0, p0, Lcom/android/camera/CaptureModule;->mNeedShowThumbnailBlur:Z

    :cond_3
    :goto_0
    return-void
.end method
