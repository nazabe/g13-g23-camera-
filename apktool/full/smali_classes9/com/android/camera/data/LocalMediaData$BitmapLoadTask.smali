.class public abstract Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;
.super Landroid/os/AsyncTask;
.source "LocalMediaData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/data/LocalMediaData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "BitmapLoadTask"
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
.field protected mView:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/android/camera/data/LocalMediaData;


# direct methods
.method protected constructor <init>(Lcom/android/camera/data/LocalMediaData;Landroid/widget/ImageView;)V
    .locals 0

    .line 937
    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 938
    iput-object p2, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->mView:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 943
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalMediaData;->isUsing()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 947
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed decoding bitmap for file:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->this$0:Lcom/android/camera/data/LocalMediaData;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mPath:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_LocalData"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 950
    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 951
    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->mView:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 952
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->mView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 934
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/data/LocalMediaData$BitmapLoadTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
