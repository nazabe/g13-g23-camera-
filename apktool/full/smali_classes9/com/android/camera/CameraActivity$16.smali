.class Lcom/android/camera/CameraActivity$16;
.super Landroid/os/AsyncTask;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/android/camera/data/MediaDetails;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;

.field final synthetic val$localData:Lcom/android/camera/data/LocalData;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;Lcom/android/camera/data/LocalData;)V
    .locals 0

    .line 2497
    iput-object p1, p0, Lcom/android/camera/CameraActivity$16;->this$0:Lcom/android/camera/CameraActivity;

    iput-object p2, p0, Lcom/android/camera/CameraActivity$16;->val$localData:Lcom/android/camera/data/LocalData;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/android/camera/data/MediaDetails;
    .locals 0

    .line 2500
    iget-object p1, p0, Lcom/android/camera/CameraActivity$16;->val$localData:Lcom/android/camera/data/LocalData;

    iget-object p0, p0, Lcom/android/camera/CameraActivity$16;->this$0:Lcom/android/camera/CameraActivity;

    invoke-interface {p1, p0}, Lcom/android/camera/data/LocalData;->getMediaDetails(Landroid/content/Context;)Lcom/android/camera/data/MediaDetails;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2497
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$16;->doInBackground([Ljava/lang/Void;)Lcom/android/camera/data/MediaDetails;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Lcom/android/camera/data/MediaDetails;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 2505
    iget-object p0, p0, Lcom/android/camera/CameraActivity$16;->this$0:Lcom/android/camera/CameraActivity;

    iget-boolean v0, p0, Lcom/android/camera/CameraActivity;->mPaused:Z

    if-nez v0, :cond_0

    .line 2506
    invoke-static {p0, p1}, Lcom/android/camera/ui/DetailsDialog;->create(Landroid/content/Context;Lcom/android/camera/data/MediaDetails;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 2497
    check-cast p1, Lcom/android/camera/data/MediaDetails;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$16;->onPostExecute(Lcom/android/camera/data/MediaDetails;)V

    return-void
.end method
