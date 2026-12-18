.class Lcom/android/camera/CameraActivity$8;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 1059
    iput-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isCameraPreview(I)Z
    .locals 1

    .line 1106
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/camera/data/LocalDataAdapter;->getLocalData(I)Lcom/android/camera/data/LocalData;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    const-string p0, "CAM_Activity"

    const-string v0, "Current data ID not found."

    .line 1108
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 1111
    :cond_0
    invoke-interface {p0}, Lcom/android/camera/data/LocalData;->getLocalDataType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    move p1, v0

    :cond_1
    return p1
.end method


# virtual methods
.method public onCurrentDataCentered(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1122
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView;->isCameraPreview()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 1127
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2900(Lcom/android/camera/CameraActivity;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1128
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/camera/CameraActivity;->access$2700(Lcom/android/camera/CameraActivity;Z)V

    .line 1130
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/FilmStripView;->getController()Lcom/android/camera/ui/FilmStripView$Controller;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmStripView$Controller;->goToFullScreen()V

    :cond_1
    return-void
.end method

.method public onCurrentDataOffCentered(I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1136
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/FilmStripView;->isCameraPreview()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 1141
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$2900(Lcom/android/camera/CameraActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1142
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$2700(Lcom/android/camera/CameraActivity;Z)V

    :cond_1
    return-void
.end method

.method public onDataDemoted(I)V
    .locals 6

    const-string v0, "Camera"

    const-string v1, "Delete"

    const-string v2, "demoted"

    const-wide/16 v3, 0x0

    .line 1071
    iget-object v5, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    .line 1073
    invoke-static {v5, p1}, Lcom/android/camera/CameraActivity;->access$2200(Lcom/android/camera/CameraActivity;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1071
    invoke-static/range {v0 .. v5}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 1075
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$2300(Lcom/android/camera/CameraActivity;I)V

    return-void
.end method

.method public onDataFocusChanged(IZ)V
    .locals 4

    .line 1148
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity$8;->isCameraPreview(I)Z

    move-result v0

    .line 1149
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/camera/ui/FilmStripView;->inFullScreen()Z

    move-result v1

    .line 1150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDataFocusChanged isPreview = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", isFullScreen = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_Activity"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 1151
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1152
    iget-object v1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    new-instance v2, Lcom/android/camera/CameraActivity$8$1;

    invoke-direct {v2, p0}, Lcom/android/camera/CameraActivity$8$1;-><init>(Lcom/android/camera/CameraActivity$8;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 1159
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2800(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/FilmStripView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/FilmStripView;->getController()Lcom/android/camera/ui/FilmStripView$Controller;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/ui/FilmStripView$Controller;->goToFirstItem()V

    .line 1161
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1162
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1163
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1169
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    new-instance v1, Lcom/android/camera/CameraActivity$8$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/camera/CameraActivity$8$2;-><init>(Lcom/android/camera/CameraActivity$8;IZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDataFullScreenChange(IZ)V
    .locals 3

    .line 1080
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity$8;->isCameraPreview(I)Z

    move-result v0

    .line 1081
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataFullScreenChange dataid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",full="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ",isCameraID="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CAM_Activity"

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_0

    if-eqz v0, :cond_0

    .line 1082
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1083
    iget-object p1, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->updateStorageSpaceAndHint()V

    :cond_0
    if-nez v0, :cond_2

    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 1088
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/android/camera/CameraActivity;->access$2400(Lcom/android/camera/CameraActivity;ZZ)V

    goto :goto_0

    .line 1089
    :cond_1
    iget-object p2, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p2}, Lcom/android/camera/CameraActivity;->access$2500(Lcom/android/camera/CameraActivity;)Landroidx/appcompat/app/ActionBar;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p2}, Lcom/android/camera/CameraActivity;->access$2500(Lcom/android/camera/CameraActivity;)Landroidx/appcompat/app/ActionBar;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/appcompat/app/ActionBar;->isShowing()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1091
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$2600(Lcom/android/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object p0

    const-wide/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onDataPromoted(I)V
    .locals 6

    const-string v0, "Camera"

    const-string v1, "Delete"

    const-string v2, "promoted"

    const-wide/16 v3, 0x0

    .line 1062
    iget-object v5, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    .line 1064
    invoke-static {v5, p1}, Lcom/android/camera/CameraActivity;->access$2200(Lcom/android/camera/CameraActivity;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/camera/util/UsageStatistics;->hashFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1062
    invoke-static/range {v0 .. v5}, Lcom/android/camera/util/UsageStatistics;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 1066
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$2300(Lcom/android/camera/CameraActivity;I)V

    return-void
.end method

.method public onReload()V
    .locals 1

    .line 1116
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/camera/CameraActivity;->access$2700(Lcom/android/camera/CameraActivity;Z)V

    return-void
.end method

.method public onToggleSystemDecorsVisibility(I)V
    .locals 1

    .line 1214
    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2500(Lcom/android/camera/CameraActivity;)Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$2500(Lcom/android/camera/CameraActivity;)Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBar;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1215
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    goto :goto_0

    .line 1218
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/CameraActivity$8;->isCameraPreview(I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1220
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1, p1}, Lcom/android/camera/CameraActivity;->access$2400(Lcom/android/camera/CameraActivity;ZZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setSystemDecorsVisibility(Z)V
    .locals 0

    .line 1227
    iget-object p0, p0, Lcom/android/camera/CameraActivity$8;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setSystemBarsVisibility(Z)V

    return-void
.end method
