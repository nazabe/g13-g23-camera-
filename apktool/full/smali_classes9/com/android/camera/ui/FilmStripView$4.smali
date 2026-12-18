.class Lcom/android/camera/ui/FilmStripView$4;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$DataAdapter$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView;->setDataAdapter(Lcom/android/camera/ui/FilmStripView$DataAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView;)V
    .locals 0

    .line 1799
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataInserted(ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 3

    .line 1821
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$1100(Lcom/android/camera/ui/FilmStripView;)[Lcom/android/camera/ui/FilmStripView$ViewItem;

    move-result-object p1

    const/4 v0, 0x2

    aget-object p1, p1, v0

    if-nez p1, :cond_0

    .line 1823
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$900(Lcom/android/camera/ui/FilmStripView;)V

    return-void

    .line 1826
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isSecureCamera()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1, p2}, Lcom/android/camera/ui/FilmStripView;->access$1200(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$ImageData;)V

    :cond_1
    const-string p1, "data inserted,update thumbnail"

    const-string p2, "CAM_FilmStripView"

    .line 1827
    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1828
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "data inserted; isThumbnailPreviewBlurShown = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isThumbnailPreviewBlurShown()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1829
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x1e

    const/4 v2, 0x1

    if-lt p1, v1, :cond_3

    .line 1830
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getIsupdateVideoThumbnailFromPreview()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1831
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureModule;->setIsupdateVideoThumbnailFromPreview(Z)V

    goto/16 :goto_0

    :cond_2
    const-string p1, "updateVoideoThumbnail Normal"

    .line 1833
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1834
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureModule;->setIsupdateVideoThumbnailNormal(Z)V

    .line 1835
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1, v2, v2}, Lcom/android/camera/CameraActivity;->updateThumbnail(ZZ)V

    goto/16 :goto_0

    .line 1837
    :cond_3
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ltz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 1838
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    if-ge p1, v1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    .line 1839
    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-nez p1, :cond_5

    .line 1840
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data inserted,update thumbnail and play shutter sound  isTakingPicture = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1841
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getIsupdateThumbnailFromPreview()Z

    move-result p1

    if-nez p1, :cond_4

    .line 1842
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1, v0, v2}, Lcom/android/camera/CameraActivity;->updateThumbnail(ZZ)V

    .line 1843
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureModule;->setIsupdateThumbnailFromPreview(Z)V

    .line 1845
    :cond_4
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getIsPlayShutterSoundBefore()Z

    move-result p1

    if-nez p1, :cond_5

    .line 1846
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->checkAndPlayShutterSound()V

    .line 1850
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isThumbnailPreviewBlurShown()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1851
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    new-instance p2, Lcom/android/camera/ui/FilmStripView$4$2;

    invoke-direct {p2, p0}, Lcom/android/camera/ui/FilmStripView$4$2;-><init>(Lcom/android/camera/ui/FilmStripView$4;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6
    return-void
.end method

.method public onDataLoaded()V
    .locals 2

    const-string v0, "CAM_FilmStripView"

    const-string v1, "data loaded,update thumbnail"

    .line 1802
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1803
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/android/camera/CameraActivity;->updateThumbnail(ZZ)V

    .line 1804
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$800(Lcom/android/camera/ui/FilmStripView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1805
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/FilmStripView$4$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/FilmStripView$4$1;-><init>(Lcom/android/camera/ui/FilmStripView$4;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1811
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/camera/ui/FilmStripView;->access$802(Lcom/android/camera/ui/FilmStripView;Z)Z

    return-void
.end method

.method public onDataRemoved(ILcom/android/camera/ui/FilmStripView$ImageData;)V
    .locals 1

    .line 1861
    iget-object v0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {v0, p1, p2}, Lcom/android/camera/ui/FilmStripView;->access$1300(Lcom/android/camera/ui/FilmStripView;ILcom/android/camera/ui/FilmStripView$ImageData;)V

    .line 1862
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$700(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/CameraActivity;->updateThumbnail(ZZ)V

    return-void
.end method

.method public onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
    .locals 0

    .line 1816
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0, p1}, Lcom/android/camera/ui/FilmStripView;->access$1000(Lcom/android/camera/ui/FilmStripView;Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V

    return-void
.end method
