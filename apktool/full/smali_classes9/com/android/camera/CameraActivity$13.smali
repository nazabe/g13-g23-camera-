.class Lcom/android/camera/CameraActivity$13;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$isVideo:Z

.field final synthetic val$needAnim:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1654
    iput-object p1, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    iput-boolean p2, p0, Lcom/android/camera/CameraActivity$13;->val$needAnim:Z

    iput-boolean p3, p0, Lcom/android/camera/CameraActivity$13;->val$isVideo:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1657
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->isCountingDown()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRecordingVideo()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isNeedHideThumbnailImage()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "CAM_Activity"

    const-string v1, "updateThumbnail VISIBLE"

    .line 1658
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1659
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1660
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    .line 1661
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v2, 0x26

    if-ge v0, v2, :cond_0

    .line 1662
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->getCaptureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/camera/CaptureUI;->setVideoSnapshotBtnVisible(Z)V

    .line 1664
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/CameraActivity$13;->val$needAnim:Z

    if-eqz v0, :cond_2

    .line 1665
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->startThumbnailAnim(Landroid/widget/ImageView;)V

    goto :goto_0

    .line 1668
    :cond_1
    sget-object v0, Lcom/android/camera/CameraActivity;->mActivity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050019

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1669
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1673
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$13;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/camera/CameraActivity$13;->val$isVideo:Z

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    return-void
.end method
