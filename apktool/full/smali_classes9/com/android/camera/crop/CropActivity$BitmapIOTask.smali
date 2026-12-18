.class Lcom/android/camera/crop/CropActivity$BitmapIOTask;
.super Landroid/os/AsyncTask;
.source "CropActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/crop/CropActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BitmapIOTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/graphics/Bitmap;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field mCrop:Landroid/graphics/RectF;

.field mFlags:I

.field mInStream:Ljava/io/InputStream;

.field mInUri:Landroid/net/Uri;

.field mOrig:Landroid/graphics/RectF;

.field mOutStream:Ljava/io/OutputStream;

.field mOutUri:Landroid/net/Uri;

.field mOutputFormat:Ljava/lang/String;

.field mPhoto:Landroid/graphics/RectF;

.field mResultIntent:Landroid/content/Intent;

.field mRotation:I

.field private final mWPManager:Landroid/app/WallpaperManager;

.field final synthetic this$0:Lcom/android/camera/crop/CropActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/camera/crop/CropActivity;Landroid/net/Uri;Landroid/net/Uri;Ljava/lang/String;ILandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;III)V
    .locals 2

    .line 369
    iput-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    .line 350
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    const/4 v1, 0x0

    .line 351
    iput v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    .line 370
    iput-object p4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutputFormat:Ljava/lang/String;

    .line 371
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutStream:Ljava/io/OutputStream;

    .line 372
    iput-object p3, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    .line 373
    iput-object p2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    .line 374
    iput p5, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    .line 375
    iput-object p6, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mCrop:Landroid/graphics/RectF;

    .line 376
    iput-object p7, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mPhoto:Landroid/graphics/RectF;

    .line 377
    iput-object p8, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOrig:Landroid/graphics/RectF;

    .line 378
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mWPManager:Landroid/app/WallpaperManager;

    .line 379
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    if-gez p9, :cond_0

    neg-int p9, p9

    .line 380
    :cond_0
    iput p9, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    .line 381
    rem-int/lit16 p9, p9, 0x168

    iput p9, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    .line 382
    div-int/lit8 p9, p9, 0x5a

    mul-int/lit8 p9, p9, 0x5a

    iput p9, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    .line 383
    invoke-static {p1, p10}, Lcom/android/camera/crop/CropActivity;->access$202(Lcom/android/camera/crop/CropActivity;I)I

    .line 384
    invoke-static {p1, p11}, Lcom/android/camera/crop/CropActivity;->access$302(Lcom/android/camera/crop/CropActivity;I)I

    and-int/lit8 p2, p5, 0x4

    if-eqz p2, :cond_2

    .line 387
    iget-object p2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    const-string p3, "CropActivity"

    if-nez p2, :cond_1

    const-string p1, "cannot write file, no output URI given"

    .line 388
    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 391
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutStream:Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 393
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "cannot write file: "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    invoke-virtual {p4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    and-int/lit8 p1, p5, 0x5

    if-eqz p1, :cond_3

    .line 399
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->regenerateInputStream()V

    :cond_3
    return-void
.end method

.method private regenerateInputStream()V
    .locals 4

    .line 355
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    const-string v1, "CropActivity"

    if-nez v0, :cond_0

    const-string p0, "cannot read original file, no input URI given"

    .line 356
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 358
    :cond_0
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    .line 360
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot read file: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Landroid/graphics/Bitmap;)Ljava/lang/Boolean;
    .locals 13

    const/4 v0, 0x0

    .line 406
    aget-object p1, p1, v0

    .line 409
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mCrop:Landroid/graphics/RectF;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mPhoto:Landroid/graphics/RectF;

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOrig:Landroid/graphics/RectF;

    if-eqz v3, :cond_0

    .line 410
    invoke-static {v1, v2, v3}, Lcom/android/camera/crop/CropMath;->getScaledCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 411
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 412
    iget v3, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 413
    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    if-eqz v1, :cond_0

    .line 415
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 416
    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 417
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    const-string v3, "cropped-rect"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 422
    :cond_0
    iget v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    and-int/lit8 v1, v1, 0x2

    const-string v2, "CropActivity"

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    .line 424
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mCrop:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mPhoto:Landroid/graphics/RectF;

    invoke-static {p1, v1, v4}, Lcom/android/camera/crop/CropActivity;->getCroppedImage(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    const v1, 0xb71b0

    .line 426
    invoke-static {p1, v1}, Lcom/android/camera/crop/CropActivity;->getDownsampledBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_1
    if-nez p1, :cond_2

    const-string p1, "could not downsample bitmap to return in data"

    .line 429
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    goto :goto_0

    .line 432
    :cond_2
    iget v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    if-lez v1, :cond_3

    .line 433
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 434
    iget v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    int-to-float v1, v1

    invoke-virtual {v9, v1}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 435
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 436
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x1

    move-object v4, p1

    .line 435
    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    move-object p1, v1

    .line 441
    :cond_3
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    const-string v4, "data"

    invoke-virtual {v1, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 446
    :cond_4
    :goto_0
    iget p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    and-int/lit8 p1, p1, 0x5

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    if-eqz p1, :cond_16

    .line 448
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mCrop:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mPhoto:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOrig:Landroid/graphics/RectF;

    invoke-static {p1, v1, v4}, Lcom/android/camera/crop/CropMath;->getScaledCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    if-nez p1, :cond_5

    const-string p0, "cannot find crop for full size image"

    .line 450
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 454
    :cond_5
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 455
    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 457
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_15

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-gtz p1, :cond_6

    goto/16 :goto_8

    :cond_6
    const/4 p1, 0x0

    .line 466
    :try_start_0
    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    invoke-static {v4, v3}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 468
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cannot open region decoder for file: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, p1

    :goto_1
    if-eqz v4, :cond_7

    .line 474
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 475
    iput-boolean v3, v5, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 476
    invoke-virtual {v4, v1, v5}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 477
    invoke-virtual {v4}, Landroid/graphics/BitmapRegionDecoder;->recycle()V

    goto :goto_2

    :cond_7
    move-object v5, p1

    :goto_2
    if-nez v5, :cond_9

    .line 482
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->regenerateInputStream()V

    .line 484
    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    if-eqz v4, :cond_8

    .line 485
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_8
    if-eqz p1, :cond_9

    .line 488
    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget v5, v1, Landroid/graphics/Rect;->top:I

    .line 489
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v6

    .line 490
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 488
    invoke-static {p1, v4, v5, v6, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v5

    :cond_9
    if-nez v5, :cond_a

    .line 495
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cannot decode file: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInUri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 499
    :cond_a
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-static {p1}, Lcom/android/camera/crop/CropActivity;->access$200(Lcom/android/camera/crop/CropActivity;)I

    move-result p1

    if-lez p1, :cond_c

    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-static {p1}, Lcom/android/camera/crop/CropActivity;->access$300(Lcom/android/camera/crop/CropActivity;)I

    move-result p1

    if-lez p1, :cond_c

    .line 500
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 501
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-direct {v1, v7, v7, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 502
    iget v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    if-lez v4, :cond_b

    int-to-float v4, v4

    .line 503
    invoke-virtual {p1, v4}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 504
    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 506
    :cond_b
    new-instance v4, Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-static {v6}, Lcom/android/camera/crop/CropActivity;->access$200(Lcom/android/camera/crop/CropActivity;)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-static {v8}, Lcom/android/camera/crop/CropActivity;->access$300(Lcom/android/camera/crop/CropActivity;)I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v4, v7, v7, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 507
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v1, v4, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 508
    iget v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 509
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    .line 510
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    float-to-int v4, v4

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 509
    invoke-static {v1, v4, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 512
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 513
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v4, v5, p1, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    move-object v5, v1

    goto :goto_3

    .line 516
    :cond_c
    iget p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    if-lez p1, :cond_d

    .line 517
    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    .line 518
    iget p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mRotation:I

    int-to-float p1, p1

    invoke-virtual {v11, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 519
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    .line 520
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    const/4 v12, 0x1

    move-object v6, v5

    .line 519
    invoke-static/range {v6 .. v12}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_d

    move-object v5, p1

    .line 526
    :cond_d
    :goto_3
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutputFormat:Ljava/lang/String;

    .line 527
    invoke-static {p1}, Lcom/android/camera/crop/CropActivity;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/crop/CropActivity;->convertExtensionToCompressFormat(Ljava/lang/String;)Landroid/graphics/Bitmap$CompressFormat;

    move-result-object p1

    .line 530
    iget v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    const/16 v4, 0x5a

    const/4 v6, 0x4

    const-string v7, "failed to compress bitmap to file: "

    if-ne v1, v6, :cond_10

    .line 531
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutStream:Ljava/io/OutputStream;

    if-eqz v1, :cond_f

    .line 532
    invoke-virtual {v5, p1, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_4

    .line 536
    :cond_e
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto/16 :goto_9

    .line 533
    :cond_f
    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_7

    .line 540
    :cond_10
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v8, 0x800

    invoke-direct {v1, v8}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 541
    invoke-virtual {v5, p1, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 545
    iget p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    and-int/2addr p1, v6

    if-eqz p1, :cond_12

    .line 546
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutStream:Ljava/io/OutputStream;

    if-nez p1, :cond_11

    .line 547
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    .line 548
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 547
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    move v0, v3

    goto :goto_6

    .line 552
    :cond_11
    :try_start_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    .line 553
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    invoke-virtual {p1, v4}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception p1

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutUri:Landroid/net/Uri;

    .line 557
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 555
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5

    .line 564
    :cond_12
    :goto_6
    iget p1, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mFlags:I

    and-int/2addr p1, v3

    if-eqz p1, :cond_16

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mWPManager:Landroid/app/WallpaperManager;

    if-eqz p0, :cond_16

    if-nez p0, :cond_13

    const-string p0, "no wallpaper manager"

    .line 566
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 570
    :cond_13
    :try_start_2
    new-instance p1, Ljava/io/ByteArrayInputStream;

    .line 571
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 570
    invoke-virtual {p0, p1}, Landroid/app/WallpaperManager;->setStream(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_9

    :catch_2
    move-exception p0

    const-string p1, "cannot write stream to wallpaper"

    .line 573
    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_7

    :cond_14
    const-string p0, "cannot compress bitmap"

    .line 579
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    move v0, v3

    goto :goto_9

    :cond_15
    :goto_8
    const-string p0, "crop has bad values for full size image"

    .line 458
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_16
    :goto_9
    xor-int/lit8 p0, v0, 0x1

    .line 584
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 338
    check-cast p1, [Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->doInBackground([Landroid/graphics/Bitmap;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 589
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mOutStream:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    .line 590
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mInStream:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    .line 591
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->this$0:Lcom/android/camera/crop/CropActivity;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p0, p0, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->mResultIntent:Landroid/content/Intent;

    invoke-static {v0, p1, p0}, Lcom/android/camera/crop/CropActivity;->access$400(Lcom/android/camera/crop/CropActivity;ZLandroid/content/Intent;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 338
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/camera/crop/CropActivity$BitmapIOTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
