.class Lcom/android/camera/CaptureModule$2;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Lcom/android/camera/MediaSaveService$OnMediaSavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;)V
    .locals 0

    .line 1154
    iput-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaSaved(Landroid/net/Uri;)V
    .locals 3

    .line 1157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMediaSaved uri = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1158
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$700(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1159
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$808(Lcom/android/camera/CaptureModule;)I

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    .line 1169
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$808(Lcom/android/camera/CaptureModule;)I

    .line 1170
    :cond_1
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1171
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0, p1}, Lcom/android/camera/CaptureModule;->access$1102(Lcom/android/camera/CaptureModule;Landroid/net/Uri;)Landroid/net/Uri;

    .line 1172
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1200(Lcom/android/camera/CaptureModule;)Landroid/location/Location;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1173
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/CameraActivity;->addNoneLocationUri(Landroid/net/Uri;)V

    .line 1177
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    if-eqz p1, :cond_4

    .line 1181
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1300(Lcom/android/camera/CaptureModule;)I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1400(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$1500(Lcom/android/camera/CaptureModule;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1182
    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/camera/CameraActivity;->notifyNewMedia(Landroid/net/Uri;)V

    .line 1183
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1, v2}, Lcom/android/camera/CaptureModule;->access$1402(Lcom/android/camera/CaptureModule;Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1190
    :catch_0
    :cond_4
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/CaptureUI;->setUriUpdateStatus(Z)V

    .line 1191
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getTryViewLastImageState()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$900(Lcom/android/camera/CaptureModule;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 1192
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->gotoGallery()V

    .line 1193
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/camera/CaptureUI;->updateTryViewLastImageState(Z)V

    .line 1196
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onMediaSaved mLongShotSaveNum = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v0}, Lcom/android/camera/CaptureModule;->access$800(Lcom/android/camera/CaptureModule;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1197
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$800(Lcom/android/camera/CaptureModule;)I

    move-result p1

    if-ne p1, v2, :cond_6

    const-string p1, "onMediaSaved updateThumbnail = "

    .line 1198
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1200
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1000(Lcom/android/camera/CaptureModule;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CaptureModule$2$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/CaptureModule$2$1;-><init>(Lcom/android/camera/CaptureModule$2;[B)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1209
    :cond_6
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_7

    .line 1210
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$000(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p1

    check-cast p1, Lcom/android/camera/DualViewCaptureModuleProxy;

    invoke-virtual {p1}, Lcom/android/camera/DualViewCaptureModuleProxy;->onMediaSaved()V

    .line 1213
    :cond_7
    iget-object p1, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p1}, Lcom/android/camera/CaptureModule;->access$1300(Lcom/android/camera/CaptureModule;)I

    move-result p1

    if-lez p1, :cond_8

    .line 1214
    iget-object p0, p0, Lcom/android/camera/CaptureModule$2;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1310(Lcom/android/camera/CaptureModule;)I

    :cond_8
    return-void
.end method
