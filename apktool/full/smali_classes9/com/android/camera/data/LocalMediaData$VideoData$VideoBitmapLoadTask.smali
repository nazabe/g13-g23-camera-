.class final Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;
.super Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;
.source "LocalMediaData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/LocalMediaData$VideoData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "VideoBitmapLoadTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/data/LocalMediaData$VideoData;


# direct methods
.method public constructor <init>(Lcom/android/camera/data/LocalMediaData$VideoData;Landroid/widget/ImageView;)V
    .locals 0

    .line 889
    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    .line 890
    invoke-direct {p0, p1, p2}, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;-><init>(Lcom/android/camera/data/LocalMediaData;Landroid/widget/ImageView;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 3

    .line 895
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    invoke-virtual {p1}, Lcom/android/camera/data/LocalMediaData;->isUsing()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 898
    :cond_0
    new-instance p1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 901
    :try_start_0
    iget-object v1, p0, Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    iget-object v1, v1, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 902
    invoke-virtual {p1}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v1

    .line 903
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    invoke-virtual {p0}, Lcom/android/camera/data/LocalMediaData;->isUsing()Z

    move-result p0

    if-eqz p0, :cond_2

    if-eqz v1, :cond_1

    .line 905
    array-length p0, v1

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    move-object v0, p0

    :cond_1
    if-nez v0, :cond_2

    .line 908
    invoke-virtual {p1}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime()Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 912
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MediaMetadataRetriever.setDataSource() fail:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 913
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "CAM_LocalData"

    .line 912
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    :cond_2
    :goto_0
    :try_start_1
    invoke-virtual {p1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_3
    :goto_1
    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 887
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalMediaData$VideoData$VideoBitmapLoadTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
