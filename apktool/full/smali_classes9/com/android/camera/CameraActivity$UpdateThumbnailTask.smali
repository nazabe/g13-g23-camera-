.class Lcom/android/camera/CameraActivity$UpdateThumbnailTask;
.super Landroid/os/AsyncTask;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateThumbnailTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private mCheckOrientation:Z

.field private mJpegData:[B

.field private mNeedAnim:Z

.field private mOrientation:I

.field private mVideoThumbnail:Z

.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;[BZZI)V
    .locals 0

    .line 1726
    iput-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 1724
    iput-boolean p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mVideoThumbnail:Z

    .line 1727
    iput-object p2, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    .line 1728
    iput-boolean p3, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mCheckOrientation:Z

    .line 1729
    iput-boolean p4, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mNeedAnim:Z

    .line 1730
    iput p5, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mOrientation:I

    return-void
.end method

.method private decodeImageCenter(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 10

    .line 1866
    new-instance v0, Lcom/android/camera/exif/ExifInterface;

    invoke-direct {v0}, Lcom/android/camera/exif/ExifInterface;-><init>()V

    const/4 v1, 0x0

    .line 1868
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    if-eqz v2, :cond_0

    .line 1869
    invoke-virtual {v0, v2}, Lcom/android/camera/exif/ExifInterface;->readExif([B)V

    goto :goto_0

    .line 1871
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/camera/exif/ExifInterface;->readExif(Ljava/lang/String;)V

    .line 1873
    :goto_0
    invoke-static {v0}, Lcom/android/camera/Exif;->getOrientation(Lcom/android/camera/exif/ExifInterface;)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1874
    :try_start_1
    invoke-virtual {v0}, Lcom/android/camera/exif/ExifInterface;->getThumbnailBitmap()Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move v2, v1

    :catch_1
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_4

    .line 1881
    iget-object v0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/CaptureModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureModule;->isRawCaptureOn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1882
    iget v2, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mOrientation:I

    .line 1883
    :cond_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    .line 1884
    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1885
    iget-object v3, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    if-eqz v3, :cond_2

    .line 1886
    array-length v4, v3

    invoke-static {v3, v1, v4, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    goto :goto_2

    .line 1888
    :cond_2
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1890
    :goto_2
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 1891
    div-int/lit16 v3, v3, 0x96

    iput v3, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1892
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1894
    iget-object p0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    if-eqz p0, :cond_3

    .line 1895
    array-length p1, p0

    invoke-static {p0, v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    .line 1897
    :cond_3
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_4
    :goto_3
    move-object v3, v0

    if-eqz v2, :cond_5

    .line 1901
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p0, v2

    .line 1902
    invoke-virtual {v8, p0}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1904
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/4 v9, 0x0

    .line 1903
    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_5
    return-object v3
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 9

    const-string p1, "updateThumbnail doInBackground"

    const-string v0, "CAM_Activity"

    .line 1735
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1737
    invoke-direct {p0, v1}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->decodeImageCenter(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1739
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getDataAdapter()Lcom/android/camera/data/LocalDataAdapter;

    move-result-object p1

    const/4 v2, 0x1

    .line 1740
    invoke-interface {p1, v2}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getImageData(I)Lcom/android/camera/ui/FilmStripView$ImageData;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p0, "backgroud upate thumbnail task,there is no img"

    .line 1742
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1746
    :cond_1
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->getContentUri()Landroid/net/Uri;

    move-result-object v3

    .line 1747
    iget-object v4, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v4, v3}, Lcom/android/camera/CameraActivity;->access$3700(Lcom/android/camera/CameraActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    const-string v5, "BurstSnap"

    .line 1748
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1749
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    const-string v6, "."

    .line 1750
    invoke-virtual {v4, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 1751
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const-string v6, "COVER"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 1752
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1753
    iget-object v4, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v4}, Lcom/android/camera/CameraActivity;->access$3800(Lcom/android/camera/CameraActivity;)Ljava/lang/String;

    move-result-object v4

    :cond_2
    if-nez v4, :cond_3

    return-object v1

    .line 1758
    :cond_3
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->isPhoto()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1759
    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$ImageData;->isGifPhoto()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1760
    iget-object p0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/camera/Thumbnail;->createGifThumbnailBitmap(Landroid/content/ContentResolver;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p1, ".dng"

    .line 1762
    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, ".raw"

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    .line 1785
    :cond_5
    invoke-static {v4, v2}, Landroid/media/ThumbnailUtils;->createImageThumbnail(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1763
    :cond_6
    :goto_0
    invoke-static {v4, v2}, Landroid/media/ThumbnailUtils;->createImageThumbnail(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_7

    return-object v1

    .line 1769
    :cond_7
    iget-object p0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0, v3}, Lcom/android/camera/CameraActivity;->access$3900(Lcom/android/camera/CameraActivity;Landroid/net/Uri;)I

    move-result p0

    if-eqz p0, :cond_9

    .line 1771
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p0, p0

    .line 1772
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-virtual {v7, p0, v2, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1774
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq p0, p1, :cond_8

    .line 1775
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    return-object p0

    :catchall_0
    move-exception p0

    const-string p1, "Failed to rotate thumbnail"

    .line 1778
    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :cond_9
    return-object p1

    .line 1789
    :cond_a
    iput-boolean v2, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mVideoThumbnail:Z

    .line 1790
    invoke-static {v3}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v3

    .line 1791
    iget-object p0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v3, v4, v2, v1}, Landroid/provider/MediaStore$Video$Thumbnails;->getThumbnail(Landroid/content/ContentResolver;JILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1719
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onCancelled(Landroid/graphics/Bitmap;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1853
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 p1, 0x0

    .line 1856
    iput-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    return-void
.end method

.method protected bridge synthetic onCancelled(Ljava/lang/Object;)V
    .locals 0

    .line 1719
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->onCancelled(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 1813
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1814
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter;->getTotalNumber()I

    move-result p1

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    const-string v4, "CAM_Activity"

    if-gt p1, v1, :cond_1

    const-string p1, "onPostExecute no pic in cam folder,set thumb to default"

    .line 1815
    invoke-static {v4, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1816
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$4100(Lcom/android/camera/CameraActivity;)Landroid/content/Context;

    move-result-object v1

    sget v5, Lcom/android/camera/CaptureUI;->mDrawableBtnThumbnail:I

    invoke-static {v1, v5}, Lcom/android/camera/util/CameraUtil;->getBitmapFromVectorDrawable(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/camera/CameraActivity;->access$4002(Lcom/android/camera/CameraActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1817
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v1}, Lcom/android/camera/CameraActivity;->access$4000(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1818
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    const-string p1, "updateThumbnail VISIBLE"

    .line 1819
    invoke-static {v4, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1821
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isRecordingVideo()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1822
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1824
    :cond_0
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1825
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1826
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {v0}, Lcom/android/camera/CameraActivity;->access$4200(Lcom/android/camera/CameraActivity;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1827
    iget-object p0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p0}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    return-void

    :cond_1
    const-string p1, "onPostExecute Clear the image resource when the bitmap is invalid."

    .line 1832
    invoke-static {v4, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1833
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1834
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    .line 1835
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/camera/ui/ThumbnailImageView;->setVideoThumbnail(Z)V

    .line 1836
    iget-object p1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$3600(Lcom/android/camera/CameraActivity;)Lcom/android/camera/ui/ThumbnailImageView;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/widget/ImageView;)V

    goto :goto_0

    .line 1843
    :cond_2
    iget-object v1, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->this$0:Lcom/android/camera/CameraActivity;

    iget-boolean v2, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mNeedAnim:Z

    iget-boolean v3, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mVideoThumbnail:Z

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/camera/CameraActivity;->updateThumbnail(Landroid/graphics/Bitmap;ZZ)V

    .line 1847
    :cond_3
    :goto_0
    iput-object v0, p0, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->mJpegData:[B

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1719
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity$UpdateThumbnailTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
