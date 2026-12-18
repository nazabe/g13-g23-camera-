.class Lcom/android/camera/CameraActivity$34;
.super Landroid/os/AsyncTask;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$callback:Lcom/android/camera/CameraActivity$OnStorageUpdateDoneListener;


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Long;
    .locals 0

    .line 4418
    iget-object p0, p0, Lcom/android/camera/CameraActivity$34;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->updateStorageSpace()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 4415
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$34;->doInBackground([Ljava/lang/Void;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Ljava/lang/Long;)V
    .locals 3

    .line 4423
    iget-object v0, p0, Lcom/android/camera/CameraActivity$34;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/CameraActivity;->updateStorageHint(J)V

    .line 4426
    iget-object v0, p0, Lcom/android/camera/CameraActivity$34;->val$callback:Lcom/android/camera/CameraActivity$OnStorageUpdateDoneListener;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/CameraActivity$34;->this$0:Lcom/android/camera/CameraActivity;

    iget-boolean p0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez p0, :cond_0

    .line 4427
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-interface {v0, p0, p1}, Lcom/android/camera/CameraActivity$OnStorageUpdateDoneListener;->onStorageUpdateDone(J)V

    goto :goto_0

    :cond_0
    const-string p0, "CAM_Activity"

    const-string p1, "ignoring storage callback after activity pause"

    .line 4429
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 4415
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$34;->onPostExecute(Ljava/lang/Long;)V

    return-void
.end method
