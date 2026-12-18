.class Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClearsightImageSaveTask"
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
.field private bayer:Lorg/codeaurora/snapcam/filter/GImage;

.field private clearsight:[B

.field private data:[B

.field private date:J

.field private depth:[B

.field private depthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

.field private exif:Lcom/android/camera/exif/ExifInterface;

.field private gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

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
.method public constructor <init>(Lcom/android/camera/MediaSaveService;[BLorg/codeaurora/snapcam/filter/GImage;Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;Ljava/lang/String;JLandroid/location/Location;IIILcom/android/camera/exif/ExifInterface;Landroid/content/ContentResolver;Lcom/android/camera/MediaSaveService$OnMediaSavedListener;Ljava/lang/String;)V
    .locals 0

    .line 525
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 526
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->clearsight:[B

    .line 527
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->bayer:Lorg/codeaurora/snapcam/filter/GImage;

    .line 528
    iput-object p4, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->depthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    .line 529
    iput-object p5, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->title:Ljava/lang/String;

    .line 530
    iput-wide p6, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->date:J

    .line 531
    iput-object p8, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->loc:Landroid/location/Location;

    .line 532
    iput p9, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->width:I

    .line 533
    iput p10, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->height:I

    .line 534
    iput p11, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->orientation:I

    .line 535
    iput-object p12, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    .line 536
    iput-object p13, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->resolver:Landroid/content/ContentResolver;

    .line 537
    iput-object p14, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    .line 538
    iput-object p15, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->pictureFormat:Ljava/lang/String;

    const/4 p1, 0x0

    .line 540
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    return-void
.end method

.method private converToJpegByte([BII)[B
    .locals 4

    .line 581
    array-length p0, p1

    new-array v0, p0, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_0

    .line 583
    aget-byte v3, p1, v2

    add-int/lit16 v3, v3, 0x100

    rem-int/lit16 v3, v3, 0x100

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 585
    :cond_0
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    move p1, v1

    :goto_1
    if-ge p1, p3, :cond_2

    move v2, v1

    :goto_2
    if-ge v2, p2, :cond_1

    mul-int v3, p1, p2

    add-int/2addr v3, v2

    .line 588
    aget v3, v0, v3

    .line 589
    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p0, v2, p1, v3}, Landroid/graphics/Bitmap;->setPixel(III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 592
    :cond_2
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 593
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p3, 0x64

    invoke-virtual {p0, p2, p3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 594
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private embedGDepthAndBayerInClearSight([B)[B
    .locals 7

    .line 598
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "embedGDepthInClearSight"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 599
    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->bayer:Lorg/codeaurora/snapcam/filter/GImage;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 604
    :cond_0
    invoke-static {}, Lcom/android/camera/util/XmpUtil;->createXMPMeta()Lcom/adobe/xmp/XMPMeta;

    move-result-object v1

    .line 606
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;
    :try_end_0
    .catch Lcom/adobe/xmp/XMPException; {:try_start_0 .. :try_end_0} :catch_1

    const-string v3, "Mime"

    const-string v4, "http://ns.google.com/photos/1.0/depthmap/"

    if-eqz v2, :cond_1

    .line 607
    :try_start_1
    invoke-virtual {v2}, Lorg/codeaurora/snapcam/filter/GDepth;->getMime()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v3, v2}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "Near"

    .line 608
    iget-object v5, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    invoke-virtual {v5}, Lorg/codeaurora/snapcam/filter/GDepth;->getNear()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v4, v2, v5}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "Far"

    .line 609
    iget-object v5, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    invoke-virtual {v5}, Lorg/codeaurora/snapcam/filter/GDepth;->getFar()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v4, v2, v5}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "Format"

    .line 610
    iget-object v5, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    invoke-virtual {v5}, Lorg/codeaurora/snapcam/filter/GDepth;->getFormat()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v2, v5}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 612
    iget-object v2, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    invoke-virtual {v2}, Lorg/codeaurora/snapcam/filter/GDepth;->getRoi()Landroid/graphics/Rect;

    move-result-object v2

    const-string v5, "RoiX"

    .line 613
    iget v6, v2, Landroid/graphics/Rect;->left:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v4, v5, v6}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "RoiY"

    .line 614
    iget v6, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v4, v5, v6}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "RoiWidth"

    .line 615
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v4, v5, v6}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "RoiHeight"

    .line 616
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v4, v5, v2}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 619
    :cond_1
    iget-object v2, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->bayer:Lorg/codeaurora/snapcam/filter/GImage;
    :try_end_1
    .catch Lcom/adobe/xmp/XMPException; {:try_start_1 .. :try_end_1} :catch_1

    const-string v5, "http://ns.google.com/photos/1.0/image/"

    if-eqz v2, :cond_2

    .line 620
    :try_start_2
    invoke-virtual {v2}, Lorg/codeaurora/snapcam/filter/GImage;->getMime()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v3, v2}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Lcom/adobe/xmp/XMPException; {:try_start_2 .. :try_end_2} :catch_1

    .line 629
    :cond_2
    invoke-static {}, Lcom/android/camera/util/XmpUtil;->createXMPMeta()Lcom/adobe/xmp/XMPMeta;

    move-result-object v2

    .line 631
    :try_start_3
    iget-object v3, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;
    :try_end_3
    .catch Lcom/adobe/xmp/XMPException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v6, "Data"

    if-eqz v3, :cond_3

    .line 632
    :try_start_4
    invoke-virtual {v3}, Lorg/codeaurora/snapcam/filter/GDepth;->getData()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v6, v3}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 635
    :cond_3
    iget-object p0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->bayer:Lorg/codeaurora/snapcam/filter/GImage;

    if-eqz p0, :cond_4

    .line 636
    invoke-virtual {p0}, Lorg/codeaurora/snapcam/filter/GImage;->getData()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, v5, v6, p0}, Lcom/adobe/xmp/XMPMeta;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_4
    .catch Lcom/adobe/xmp/XMPException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 639
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object v3

    const-string v4, "create extended XMPMeta error"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 643
    :cond_4
    :goto_0
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 644
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 645
    invoke-static {p0, p1, v1, v2}, Lcom/android/camera/util/XmpUtil;->writeXMPMeta(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/adobe/xmp/XMPMeta;Lcom/adobe/xmp/XMPMeta;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 646
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 648
    :cond_5
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object p0

    const-string p1, "embedGDepthInClearSight failure "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_1
    move-exception p0

    .line 625
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object p1

    const-string v1, "create XMPMeta error"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    .line 600
    :cond_6
    :goto_1
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object p0

    const-string p1, "clearSightImageBytes is null"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/net/Uri;
    .locals 11

    .line 550
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->depthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    if-eqz p1, :cond_0

    .line 551
    iget-object v0, p1, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->rawDepth:[B

    iget v1, p1, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->width:I

    iget v2, p1, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->height:I

    invoke-direct {p0, v0, v1, v2}, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->converToJpegByte([BII)[B

    move-result-object v0

    iput-object v0, p1, Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;->buffer:[B

    .line 552
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->depthMap:Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;

    invoke-static {p1}, Lorg/codeaurora/snapcam/filter/GDepth;->createGDepth(Lorg/codeaurora/snapcam/filter/GDepth$DepthMap;)Lorg/codeaurora/snapcam/filter/GDepth;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->gDepth:Lorg/codeaurora/snapcam/filter/GDepth;

    .line 554
    :cond_0
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->clearsight:[B

    invoke-direct {p0, p1}, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->embedGDepthAndBayerInClearSight([B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->data:[B

    if-nez p1, :cond_1

    .line 556
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->clearsight:[B

    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->data:[B

    .line 557
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object p1

    const-string v0, "embedGDepthAndBayerInClearSight fail"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    :cond_1
    iget p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->width:I

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->height:I

    if-nez p1, :cond_3

    .line 562
    :cond_2
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 563
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 564
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->data:[B

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 565
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->width:I

    .line 566
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->height:I

    .line 568
    :cond_3
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->resolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->title:Ljava/lang/String;

    iget-wide v2, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->date:J

    iget-object v4, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->loc:Landroid/location/Location;

    iget v5, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->orientation:I

    iget-object v6, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->exif:Lcom/android/camera/exif/ExifInterface;

    iget-object v7, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->data:[B

    iget v8, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->width:I

    iget v9, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->height:I

    iget-object v10, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->pictureFormat:Ljava/lang/String;

    invoke-static/range {v0 .. v10}, Lcom/android/camera/Storage;->addImage(Landroid/content/ContentResolver;Ljava/lang/String;JLandroid/location/Location;ILcom/android/camera/exif/ExifInterface;[BIILjava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 504
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->doInBackground([Ljava/lang/Void;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/net/Uri;)V
    .locals 3

    .line 574
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->listener:Lcom/android/camera/MediaSaveService$OnMediaSavedListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/android/camera/MediaSaveService$OnMediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V

    .line 575
    :cond_0
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {p1}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result p1

    .line 576
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/MediaSaveService;->access$022(Lcom/android/camera/MediaSaveService;J)J

    .line 577
    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-virtual {v0}, Lcom/android/camera/MediaSaveService;->isQueueFull()Z

    move-result v0

    if-eq v0, p1, :cond_1

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-static {p0}, Lcom/android/camera/MediaSaveService;->access$100(Lcom/android/camera/MediaSaveService;)V

    :cond_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 504
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$ClearsightImageSaveTask;->onPostExecute(Landroid/net/Uri;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 0
    return-void
.end method
