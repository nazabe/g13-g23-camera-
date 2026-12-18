.class public final Lcom/android/camera/crop/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# static fields
.field private static final BITMAP_LOAD_BACKOUT_ATTEMPTS:I = 0x5

.field public static final DEFAULT_COMPRESS_QUALITY:I = 0x5f

.field public static final JPEG_MIME_TYPE:Ljava/lang/String; = "image/jpeg"

.field private static final LOGTAG:Ljava/lang/String; = "ImageLoader"

.field public static final ORI_FLIP_HOR:I = 0x2

.field public static final ORI_FLIP_VERT:I = 0x4

.field public static final ORI_NORMAL:I = 0x1

.field public static final ORI_ROTATE_180:I = 0x3

.field public static final ORI_ROTATE_270:I = 0x8

.field public static final ORI_ROTATE_90:I = 0x6

.field public static final ORI_TRANSPOSE:I = 0x5

.field public static final ORI_TRANSVERSE:I = 0x7

.field private static final OVERDRAW_ZOOM:F = 1.2f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeResourceWithBackouts(Landroid/content/res/Resources;Landroid/graphics/BitmapFactory$Options;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 391
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 392
    iput v1, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    move-object v3, v0

    move v4, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 399
    :try_start_0
    invoke-static {p0, p2, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v2

    goto :goto_0

    :catch_0
    move-exception v3

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x5

    if-ge v4, v5, :cond_1

    .line 408
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 409
    iget v3, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v3, v3, 0x2

    iput v3, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    move-object v3, v0

    goto :goto_0

    .line 405
    :cond_1
    throw v3

    :cond_2
    return-object v3
.end method

.method public static getExif(Landroid/content/Context;Landroid/net/Uri;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 416
    invoke-static {p0, p1}, Lcom/android/camera/crop/ImageLoader;->getLocalPathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 418
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 419
    invoke-static {v0}, Lcom/android/camera/crop/ImageLoader;->getMimeType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/jpeg"

    .line 420
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 424
    :cond_0
    :try_start_0
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 425
    invoke-virtual {v0, p0}, Lcom/android/camera/exif/ExifInterface;->readExif(Ljava/lang/String;)V

    .line 426
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->getAllTags()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "ImageLoader"

    const-string v1, "Failed to read EXIF tags"

    .line 429
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-object p1
.end method

.method public static getLocalPathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_data"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 80
    :cond_0
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    .line 81
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 82
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 83
    invoke-static {p1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    return-object p0
.end method

.method public static getMetadataOrientation(Landroid/content/Context;Landroid/net/Uri;)I
    .locals 9

    if-eqz p1, :cond_6

    if-eqz p0, :cond_6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 99
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-array v4, v0, [Ljava/lang/String;

    const-string p0, "orientation"

    const/4 v8, 0x0

    aput-object p0, v4, v8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 102
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 103
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result p0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x5a

    if-eq p0, p1, :cond_2

    const/16 p1, 0xb4

    if-eq p0, p1, :cond_1

    const/16 p1, 0x10e

    if-eq p0, p1, :cond_0

    .line 122
    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    return v0

    :cond_0
    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    const/16 p0, 0x8

    return p0

    :cond_1
    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    const/4 p0, 0x3

    return p0

    :cond_2
    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    const/4 p0, 0x6

    return p0

    :catchall_0
    move-exception p0

    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    .line 123
    throw p0

    .line 122
    :catch_0
    :cond_3
    invoke-static {v1}, Lcom/android/camera/crop/Utils;->closeSilently(Landroid/database/Cursor;)V

    const-string p0, "file"

    .line 126
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 127
    invoke-static {p1}, Lcom/android/camera/crop/ImageLoader;->getMimeType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "image/jpeg"

    .line 128
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v0

    .line 131
    :cond_4
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 132
    new-instance p1, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {p1}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    .line 134
    :try_start_1
    invoke-virtual {p1, p0}, Lcom/android/camera/exif/ExifInterface;->readExif(Ljava/lang/String;)V

    .line 135
    sget p0, Lcom/android/camera/exif/ExifInterface;->TAG_ORIENTATION:I

    invoke-virtual {p1, p0}, Lcom/android/camera/exif/ExifInterface;->getTagIntValue(I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 137
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    packed-switch p0, :pswitch_data_0

    return v0

    :pswitch_0
    return p0

    :catch_1
    move-exception p0

    const-string p1, "ImageLoader"

    const-string v1, "Failed to read EXIF orientation"

    .line 153
    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5
    return v0

    .line 93
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad argument to getOrientation"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getMetadataRotation(Landroid/content/Context;Landroid/net/Uri;)I
    .locals 0

    .line 164
    invoke-static {p0, p1}, Lcom/android/camera/crop/ImageLoader;->getMetadataOrientation(Landroid/content/Context;Landroid/net/Uri;)I

    move-result p0

    const/4 p1, 0x3

    if-eq p0, p1, :cond_2

    const/4 p1, 0x6

    if-eq p0, p1, :cond_1

    const/16 p1, 0x8

    if-eq p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0x5a

    return p0

    :cond_2
    const/16 p0, 0xb4

    return p0
.end method

.method public static getMimeType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 66
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 69
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static loadBitmap(Landroid/content/Context;Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 4

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 254
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    :try_start_1
    invoke-static {p0, v0, p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 259
    invoke-static {p0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    return-object p1

    :catch_0
    move-exception p2

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p2

    move-object p0, v0

    :goto_0
    :try_start_2
    const-string v1, "ImageLoader"

    .line 257
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FileNotFoundException for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 259
    invoke-static {p0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    return-object v0

    :catchall_1
    move-exception p1

    move-object v0, p0

    :goto_1
    invoke-static {v0}, Lcom/android/camera/crop/Utils;->closeSilently(Ljava/io/Closeable;)V

    .line 260
    throw p1

    .line 250
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad argument to loadBitmap"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static loadBitmapBounds(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Rect;
    .locals 2

    .line 229
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 230
    invoke-static {p0, p1, v0}, Lcom/android/camera/crop/ImageLoader;->loadBitmap(Landroid/content/Context;Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 231
    new-instance p0, Landroid/graphics/Rect;

    iget p1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, p1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public static loadBitmapWithBackouts(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .locals 6

    const/4 v0, 0x1

    if-gtz p2, :cond_0

    move p2, v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move v4, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 354
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/android/camera/crop/ImageLoader;->loadDownsampledBitmap(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    goto :goto_0

    :catch_0
    move-exception v3

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x5

    if-ge v4, v5, :cond_1

    .line 362
    invoke-static {}, Ljava/lang/System;->gc()V

    mul-int/lit8 p2, p2, 0x2

    move-object v3, v1

    goto :goto_0

    .line 359
    :cond_1
    throw v3

    :cond_2
    return-object v3
.end method

.method public static loadConstrainedBitmap(Landroid/net/Uri;Landroid/content/Context;ILandroid/graphics/Rect;Z)Landroid/graphics/Bitmap;
    .locals 3

    if-lez p2, :cond_6

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    .line 282
    invoke-static {p1, p0}, Lcom/android/camera/crop/ImageLoader;->loadBitmapBounds(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Rect;

    move-result-object v0

    if-eqz p3, :cond_0

    .line 284
    invoke-virtual {p3, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 286
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p3

    .line 287
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    const/4 v1, 0x0

    if-lez p3, :cond_5

    if-gtz v0, :cond_1

    goto :goto_2

    :cond_1
    if-eqz p4, :cond_2

    .line 297
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p4

    goto :goto_0

    .line 299
    :cond_2
    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p4

    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-le p4, p2, :cond_3

    ushr-int/lit8 p4, p4, 0x1

    shl-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    if-lez v2, :cond_5

    .line 309
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    div-int/2addr p2, v2

    if-gtz p2, :cond_4

    goto :goto_2

    .line 312
    :cond_4
    invoke-static {p1, p0, v2}, Lcom/android/camera/crop/ImageLoader;->loadDownsampledBitmap(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    return-object v1

    .line 279
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad argument to getScaledBitmap"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static loadDownsampledBitmap(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 238
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 239
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 240
    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 241
    invoke-static {p0, p1, v0}, Lcom/android/camera/crop/ImageLoader;->loadBitmap(Landroid/content/Context;Landroid/net/Uri;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static loadOrientedBitmapWithBackouts(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .locals 0

    .line 375
    invoke-static {p0, p1, p2}, Lcom/android/camera/crop/ImageLoader;->loadBitmapWithBackouts(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 379
    :cond_0
    invoke-static {p0, p1}, Lcom/android/camera/crop/ImageLoader;->getMetadataOrientation(Landroid/content/Context;Landroid/net/Uri;)I

    move-result p0

    .line 380
    invoke-static {p2, p0}, Lcom/android/camera/crop/ImageLoader;->orientBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static loadOrientedConstrainedBitmap(Landroid/net/Uri;Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 330
    invoke-static {p0, p1, p2, p4, v0}, Lcom/android/camera/crop/ImageLoader;->loadConstrainedBitmap(Landroid/net/Uri;Landroid/content/Context;ILandroid/graphics/Rect;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 332
    invoke-static {p0, p3}, Lcom/android/camera/crop/ImageLoader;->orientBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 333
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq p1, p2, :cond_0

    const/4 p1, 0x1

    .line 334
    invoke-virtual {p0, p2, p1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static orientBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 9

    .line 182
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 183
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 184
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/4 v2, 0x6

    if-eq p1, v2, :cond_0

    const/16 v2, 0x8

    if-eq p1, v2, :cond_0

    const/4 v2, 0x5

    if-eq p1, v2, :cond_0

    const/4 v2, 0x7

    if-ne p1, v2, :cond_1

    :cond_0
    move v8, v1

    move v1, v0

    move v0, v8

    :cond_1
    const/high16 v2, 0x43870000    # 270.0f

    const/high16 v3, 0x42b40000    # 90.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v7, 0x40000000    # 2.0f

    packed-switch p1, :pswitch_data_0

    return-object p0

    :pswitch_0
    int-to-float p1, v0

    div-float/2addr p1, v7

    int-to-float v0, v1

    div-float/2addr v0, v7

    .line 201
    invoke-virtual {v5, v2, p1, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_0

    :pswitch_1
    int-to-float p1, v0

    div-float/2addr p1, v7

    int-to-float v0, v1

    div-float/2addr v0, v7

    .line 214
    invoke-virtual {v5, v2, p1, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 215
    invoke-virtual {v5, v4, v6}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_0

    :pswitch_2
    int-to-float p1, v0

    div-float/2addr p1, v7

    int-to-float v0, v1

    div-float/2addr v0, v7

    .line 195
    invoke-virtual {v5, v3, p1, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_0

    :pswitch_3
    int-to-float p1, v0

    div-float/2addr p1, v7

    int-to-float v0, v1

    div-float/2addr v0, v7

    .line 210
    invoke-virtual {v5, v3, p1, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 211
    invoke-virtual {v5, v4, v6}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_0

    .line 207
    :pswitch_4
    invoke-virtual {v5, v4, v6}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_0

    :pswitch_5
    int-to-float p1, v0

    div-float/2addr p1, v7

    int-to-float v0, v1

    div-float/2addr v0, v7

    const/high16 v1, 0x43340000    # 180.0f

    .line 198
    invoke-virtual {v5, v1, p1, v0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    goto :goto_0

    .line 204
    :pswitch_6
    invoke-virtual {v5, v6, v4}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 221
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 222
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p0

    .line 221
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
