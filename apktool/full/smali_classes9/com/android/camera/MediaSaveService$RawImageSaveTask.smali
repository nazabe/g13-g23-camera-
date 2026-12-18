.class Lcom/android/camera/MediaSaveService$RawImageSaveTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RawImageSaveTask"
.end annotation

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
.field private data:[B

.field private pictureFormat:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/camera/MediaSaveService;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 353
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->data:[B

    .line 354
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->title:Ljava/lang/String;

    .line 355
    iput-object p4, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->pictureFormat:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Long;
    .locals 1

    .line 365
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->title:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->data:[B

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/android/camera/Storage;->addRawImage(Ljava/lang/String;[BLjava/lang/String;)J

    move-result-wide p0

    .line 366
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p0, p1}, Ljava/lang/Long;-><init>(J)V

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 347
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Ljava/lang/Long;)V
    .locals 3

    .line 371
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {p1}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    .line 372
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/MediaSaveService;->access$022(Lcom/android/camera/MediaSaveService;J)J

    .line 373
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eq v0, p1, :cond_0

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {p0}, Lcom/android/camera/MediaSaveService;->access$100(Lcom/android/camera/MediaSaveService;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 347
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$RawImageSaveTask;->onPostExecute(Ljava/lang/Long;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 360
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
