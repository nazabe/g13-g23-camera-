.class Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HEIFImageSaveTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# instance fields
.field private data:[B

.field private date:J

.field private exif:Lcom/android/camera/exif/ExifInterface;

.field private height:I

.field private listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

.field private loc:Landroid/location/Location;

.field private orientation:I

.field private pictureFormat:Ljava/lang/String;

.field private quality:I

.field private resolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/camera/MediaSaveService;

.field private title:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;ILjava/lang/String;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 394
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->data:[B

    .line 395
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->title:Ljava/lang/String;

    .line 396
    iput-wide p4, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->date:J

    .line 397
    iput-object p6, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->loc:Landroid/location/Location;

    .line 398
    iput p7, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->width:I

    .line 399
    iput p8, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->height:I

    .line 400
    iput p9, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->orientation:I

    .line 401
    iput-object p10, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    .line 402
    iput-object p11, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->resolver:Landroid/content/ContentResolver;

    .line 403
    iput-object p12, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    .line 404
    iput p13, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->quality:I

    .line 405
    iput-object p14, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->pictureFormat:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/net/Uri;
    .locals 12

    .line 415
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->resolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->title:Ljava/lang/String;

    iget-wide v2, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->date:J

    iget-object v4, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->loc:Landroid/location/Location;

    iget v5, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->orientation:I

    iget-object v6, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    iget-object v7, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->data:[B

    iget v8, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->width:I

    iget v9, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->height:I

    iget v10, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->quality:I

    iget-object v11, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static/range {v0 .. v11}, Lcom/android/camera/Storage;->addHeifImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIIILjava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 377
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->doInBackground([Ljava/lang/Void;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/net/Uri;)V
    .locals 3

    .line 422
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {p1}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    .line 423
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/MediaSaveService;->access$022(Lcom/android/camera/MediaSaveService;J)J

    .line 424
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eq v0, p1, :cond_0

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {p0}, Lcom/android/camera/MediaSaveService;->access$100(Lcom/android/camera/MediaSaveService;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 377
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$HEIFImageSaveTask;->onPostExecute(Landroid/net/Uri;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 410
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
