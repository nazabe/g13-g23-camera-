.class Lcom/android/camera/MediaSaveService$MpoSaveTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MpoSaveTask"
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
.field private bayerImage:[B

.field private csImage:[B

.field private date:J

.field private height:I

.field private listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

.field private loc:Landroid/location/Location;

.field private monoImage:[B

.field private orientation:I

.field private pictureFormat:Ljava/lang/String;

.field private resolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/camera/MediaSaveService;

.field private title:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Lcom/android/camera/MediaSaveService;[B[B[BIILjava/lang/String;JLandroid/location/Location;ILcom/android/camera/MediaSaveService$OnMediaSavedListener;Landroid/content/ContentResolver;Ljava/lang/String;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 284
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->csImage:[B

    .line 285
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->bayerImage:[B

    .line 286
    iput-object p4, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->monoImage:[B

    .line 287
    iput-object p7, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->title:Ljava/lang/String;

    .line 288
    iput-wide p8, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->date:J

    .line 289
    iput-object p10, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->loc:Landroid/location/Location;

    .line 290
    iput p5, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->width:I

    .line 291
    iput p6, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->height:I

    .line 292
    iput p11, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->orientation:I

    .line 293
    iput-object p13, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->resolver:Landroid/content/ContentResolver;

    .line 294
    iput-object p12, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    .line 295
    iput-object p14, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->pictureFormat:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/net/Uri;
    .locals 14

    .line 301
    new-instance p1, Lcom/android/camera/mpo/MpoData;

    invoke-direct {p1}, Lcom/android/camera/mpo/MpoData;-><init>()V

    .line 302
    new-instance v0, Lcom/android/camera/mpo/MpoImageData;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->bayerImage:[B

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-direct {v0, v1, v2}, Lcom/android/camera/mpo/MpoImageData;-><init>([BLjava/nio/ByteOrder;)V

    .line 305
    new-instance v1, Lcom/android/camera/mpo/MpoImageData;

    iget-object v3, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->monoImage:[B

    invoke-direct {v1, v3, v2}, Lcom/android/camera/mpo/MpoImageData;-><init>([BLjava/nio/ByteOrder;)V

    .line 308
    iget-object v3, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->csImage:[B

    if-nez v3, :cond_0

    .line 309
    invoke-virtual {p1, v1}, Lcom/android/camera/mpo/MpoData;->addAuxiliaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V

    .line 310
    invoke-virtual {p1, v0}, Lcom/android/camera/mpo/MpoData;->setPrimaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V

    goto :goto_0

    .line 312
    :cond_0
    new-instance v4, Lcom/android/camera/mpo/MpoImageData;

    invoke-direct {v4, v3, v2}, Lcom/android/camera/mpo/MpoImageData;-><init>([BLjava/nio/ByteOrder;)V

    .line 315
    invoke-virtual {p1, v0}, Lcom/android/camera/mpo/MpoData;->addAuxiliaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V

    .line 316
    invoke-virtual {p1, v1}, Lcom/android/camera/mpo/MpoData;->addAuxiliaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V

    .line 317
    invoke-virtual {p1, v4}, Lcom/android/camera/mpo/MpoData;->setPrimaryMpoImage(Lcom/android/camera/mpo/MpoImageData;)V

    .line 321
    :goto_0
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/camera/Storage;->generateFilepath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 322
    invoke-static {p1, v10}, Lcom/android/camera/mpo/MpoInterface;->writeMpo(Lcom/android/camera/mpo/MpoData;Ljava/lang/String;)I

    move-result p1

    .line 324
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 325
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 326
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int p1, v0

    :cond_1
    move v9, p1

    .line 328
    iget-object v2, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->resolver:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->title:Ljava/lang/String;

    iget-wide v4, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->date:J

    iget-object v6, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->loc:Landroid/location/Location;

    iget v7, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->orientation:I

    const/4 v8, 0x0

    iget v11, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->width:I

    iget v12, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->height:I

    iget-object v13, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static/range {v2 .. v13}, Lcom/android/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;ILjava/lang/String;IILjava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 267
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$MpoSaveTask;->doInBackground([Ljava/lang/Void;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/net/Uri;)V
    .locals 3

    .line 334
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    if-eqz v0, :cond_0

    .line 335
    invoke-interface {v0, p1}, Lcom/android/camera/MediaSaveService$OnMediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V

    .line 336
    :cond_0
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {p1}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    .line 337
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->csImage:[B

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 338
    :cond_1
    array-length v0, v0

    :goto_0
    iget-object v1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->bayerImage:[B

    array-length v1, v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->monoImage:[B

    array-length v1, v1

    add-int/2addr v0, v1

    int-to-long v0, v0

    .line 341
    iget-object v2, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {v2, v0, v1}, Lcom/android/camera/MediaSaveService;->access$022(Lcom/android/camera/MediaSaveService;J)J

    .line 342
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eq v0, p1, :cond_2

    .line 343
    iget-object p0, p0, Lcom/android/camera/MediaSaveService$MpoSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {p0}, Lcom/android/camera/MediaSaveService;->access$100(Lcom/android/camera/MediaSaveService;)V

    :cond_2
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 267
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$MpoSaveTask;->onPostExecute(Landroid/net/Uri;)V

    return-void
.end method
