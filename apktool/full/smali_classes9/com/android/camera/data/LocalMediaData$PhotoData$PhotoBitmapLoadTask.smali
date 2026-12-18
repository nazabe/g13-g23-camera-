.class final Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;
.super Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;
.source "LocalMediaData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/LocalMediaData$PhotoData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PhotoBitmapLoadTask"
.end annotation


# instance fields
.field private final mAdapter:Lcom/android/camera/data/LocalDataAdapter;

.field private final mDecodeHeight:I

.field private final mDecodeWidth:I

.field private mNeedsRefresh:Z

.field private final mResolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;


# direct methods
.method public constructor <init>(Lcom/android/camera/data/LocalMediaData$PhotoData;Landroid/widget/ImageView;IILandroid/content/ContentResolver;Lcom/android/camera/data/LocalDataAdapter;)V
    .locals 0

    .line 554
    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    .line 555
    invoke-direct {p0, p1, p2}, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;-><init>(Lcom/android/camera/data/LocalMediaData;Landroid/widget/ImageView;)V

    .line 556
    iput p3, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeWidth:I

    .line 557
    iput p4, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeHeight:I

    .line 558
    iput-object p5, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mResolver:Landroid/content/ContentResolver;

    .line 559
    iput-object p6, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 11

    .line 565
    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    iget v0, p1, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    iget v1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeWidth:I

    const/4 v2, 0x1

    if-gt v0, v1, :cond_1

    iget v0, p1, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    iget v1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeHeight:I

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v2

    goto :goto_1

    .line 566
    :cond_1
    :goto_0
    iget p1, p1, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    int-to-float p1, p1

    iget v0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeHeight:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 567
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    iget v0, v0, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mDecodeWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 568
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 578
    :goto_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 579
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 580
    iget-object v1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    iget-object v1, v1, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 581
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_2

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    move v0, v1

    :goto_2
    const/4 v3, 0x0

    if-lez v1, :cond_4

    if-lez v0, :cond_4

    .line 589
    iget-object v4, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    iget v5, v4, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    if-ne v1, v5, :cond_3

    iget v5, v4, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    if-eq v0, v5, :cond_4

    .line 595
    :cond_3
    iput-boolean v2, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mNeedsRefresh:Z

    .line 596
    iput v1, v4, Lcom/android/camera/data/LocalMediaData;->mWidth:I

    .line 597
    iput v0, v4, Lcom/android/camera/data/LocalMediaData;->mHeight:I

    .line 598
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Uri "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-virtual {p0}, Lcom/android/camera/data/LocalMediaData$PhotoData;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " has been updated with correct size!"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_PhotoData"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 603
    :cond_4
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 604
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 605
    invoke-static {}, Lcom/android/camera/data/LocalMediaData$PhotoData;->access$000()[B

    move-result-object p1

    iput-object p1, v0, Landroid/graphics/BitmapFactory$Options;->inTempStorage:[B

    .line 606
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-virtual {p1}, Lcom/android/camera/data/LocalMediaData;->isUsing()Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_5

    .line 609
    :cond_5
    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    iget-object p1, p1, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 611
    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-static {p1}, Lcom/android/camera/data/LocalMediaData$PhotoData;->access$100(Lcom/android/camera/data/LocalMediaData$PhotoData;)I

    move-result p1

    if-eqz p1, :cond_8

    if-eqz v4, :cond_8

    .line 612
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-virtual {p1}, Lcom/android/camera/data/LocalMediaData;->isUsing()Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_3

    .line 615
    :cond_6
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 616
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-static {p0}, Lcom/android/camera/data/LocalMediaData$PhotoData;->access$100(Lcom/android/camera/data/LocalMediaData$PhotoData;)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v9, p0}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 617
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_4

    :cond_7
    :goto_3
    return-object v3

    :cond_8
    :goto_4
    return-object v4

    :cond_9
    :goto_5
    return-object v3
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 544
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 624
    invoke-super {p0, p1}, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    .line 625
    iget-boolean p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mNeedsRefresh:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mAdapter:Lcom/android/camera/data/LocalDataAdapter;

    if-eqz p1, :cond_0

    .line 626
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->mResolver:Landroid/content/ContentResolver;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$PhotoData;

    invoke-virtual {p0}, Lcom/android/camera/data/LocalMediaData$PhotoData;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lcom/android/camera/data/LocalDataAdapter;->refresh(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 544
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalMediaData$PhotoData$PhotoBitmapLoadTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
