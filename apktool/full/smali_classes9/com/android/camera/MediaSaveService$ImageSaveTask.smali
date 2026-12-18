.class Lcom/android/camera/MediaSaveService$ImageSaveTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageSaveTask"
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

.field private resolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/camera/MediaSaveService;

.field private title:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Lcom/android/camera/MediaSaveService;[BLjava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Ljava/lang/String;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 443
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->data:[B

    .line 444
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->title:Ljava/lang/String;

    .line 445
    iput-wide p4, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->date:J

    .line 446
    iput-object p6, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->loc:Landroid/location/Location;

    .line 447
    iput p7, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->width:I

    .line 448
    iput p8, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->height:I

    .line 449
    iput p9, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->orientation:I

    .line 450
    iput-object p10, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    .line 451
    iput-object p11, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->resolver:Landroid/content/ContentResolver;

    .line 452
    iput-object p12, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    .line 453
    iput-object p13, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->pictureFormat:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/net/Uri;
    .locals 11

    .line 463
    iget p1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->width:I

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->height:I

    if-nez p1, :cond_1

    .line 465
    :cond_0
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 466
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 467
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->data:[B

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 468
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->width:I

    .line 469
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput p1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->height:I

    .line 471
    :cond_1
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->resolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->title:Ljava/lang/String;

    iget-wide v2, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->date:J

    iget-object v4, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->loc:Landroid/location/Location;

    iget v5, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->orientation:I

    iget-object v6, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    iget-object v7, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->data:[B

    iget v8, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->width:I

    iget v9, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->height:I

    iget-object v10, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static/range {v0 .. v10}, Lcom/android/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 428
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$ImageSaveTask;->doInBackground([Ljava/lang/Void;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/net/Uri;)V
    .locals 3

    .line 477
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/android/camera/MediaSaveService$OnMediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V

    .line 478
    :cond_0
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {p1}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    .line 479
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/MediaSaveService;->access$022(Lcom/android/camera/MediaSaveService;J)J

    .line 480
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eq v0, p1, :cond_1

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$ImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {p0}, Lcom/android/camera/MediaSaveService;->access$100(Lcom/android/camera/MediaSaveService;)V

    :cond_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 428
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$ImageSaveTask;->onPostExecute(Landroid/net/Uri;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 0
    return-void
.end method
