.class Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;
.super Landroid/os/AsyncTask;
.source "ZoomView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ZoomView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodePartialBitmap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/graphics/RectF;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ZoomView;


# direct methods
.method private constructor <init>(Lcom/android/camera/ui/ZoomView;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/ui/ZoomView;Lcom/android/camera/ui/ZoomView$1;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;-><init>(Lcom/android/camera/ui/ZoomView;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Landroid/graphics/RectF;)Landroid/graphics/Bitmap;
    .locals 11

    const/4 v0, 0x0

    .line 56
    aget-object p1, p1, v0

    .line 60
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v2}, Lcom/android/camera/ui/ZoomView;->access$000(Lcom/android/camera/ui/ZoomView;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v3}, Lcom/android/camera/ui/ZoomView;->access$100(Lcom/android/camera/ui/ZoomView;)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 61
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 62
    iget-object v3, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v3}, Lcom/android/camera/ui/ZoomView;->access$200(Lcom/android/camera/ui/ZoomView;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v4, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 63
    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 66
    iget v3, v1, Landroid/graphics/RectF;->left:F

    neg-float v3, v3

    iget v5, v1, Landroid/graphics/RectF;->top:F

    neg-float v5, v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 67
    new-instance v3, Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v5}, Lcom/android/camera/ui/ZoomView;->access$000(Lcom/android/camera/ui/ZoomView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    iget-object v6, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    .line 68
    invoke-static {v6}, Lcom/android/camera/ui/ZoomView;->access$100(Lcom/android/camera/ui/ZoomView;)I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    invoke-direct {v3, v4, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 67
    invoke-virtual {v2, v1, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 71
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 72
    iget-object v5, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v5}, Lcom/android/camera/ui/ZoomView;->access$300(Lcom/android/camera/ui/ZoomView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    iget-object v6, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v6}, Lcom/android/camera/ui/ZoomView;->access$400(Lcom/android/camera/ui/ZoomView;)I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    invoke-virtual {v3, v4, v4, v5, v6}, Landroid/graphics/RectF;->intersect(FFFF)Z

    .line 77
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 78
    sget-object v5, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v4, p1, v1, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 79
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 80
    invoke-virtual {v4, p1, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 84
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 85
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 86
    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 87
    invoke-virtual {v3, v1, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 90
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 91
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 94
    iget-object v1, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v1}, Lcom/android/camera/ui/ZoomView;->access$000(Lcom/android/camera/ui/ZoomView;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v2}, Lcom/android/camera/ui/ZoomView;->access$100(Lcom/android/camera/ui/ZoomView;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/Rect;->intersect(IIII)Z

    .line 96
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    const-string v2, "ZoomView"

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 101
    :cond_0
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v3

    .line 105
    :cond_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 107
    iget-object v4, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v4}, Lcom/android/camera/ui/ZoomView;->access$200(Lcom/android/camera/ui/ZoomView;)I

    move-result v4

    add-int/lit16 v4, v4, 0x168

    rem-int/lit16 v4, v4, 0xb4

    if-nez v4, :cond_2

    .line 108
    iget-object v4, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-static {v4, v5, v6}, Lcom/android/camera/ui/ZoomView;->access$500(Lcom/android/camera/ui/ZoomView;II)I

    move-result v4

    iput v4, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_0

    .line 114
    :cond_2
    iget-object v4, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-static {v4, v5, v6}, Lcom/android/camera/ui/ZoomView;->access$500(Lcom/android/camera/ui/ZoomView;II)I

    move-result v4

    iput v4, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 117
    :goto_0
    iget-object v4, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v4}, Lcom/android/camera/ui/ZoomView;->access$600(Lcom/android/camera/ui/ZoomView;)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v4

    if-nez v4, :cond_3

    .line 118
    iget-object v4, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v4}, Lcom/android/camera/ui/ZoomView;->access$700(Lcom/android/camera/ui/ZoomView;)Ljava/io/InputStream;

    move-result-object v4

    .line 120
    :try_start_0
    iget-object v5, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v4, v0}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/android/camera/ui/ZoomView;->access$602(Lcom/android/camera/ui/ZoomView;Landroid/graphics/BitmapRegionDecoder;)Landroid/graphics/BitmapRegionDecoder;

    .line 121
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "Failed to instantiate region decoder"

    .line 123
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v0}, Lcom/android/camera/ui/ZoomView;->access$600(Lcom/android/camera/ui/ZoomView;)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v0

    if-nez v0, :cond_4

    return-object v3

    .line 129
    :cond_4
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {v0}, Lcom/android/camera/ui/ZoomView;->access$600(Lcom/android/camera/ui/ZoomView;)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 130
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_5

    return-object v3

    .line 133
    :cond_5
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 134
    iget-object p0, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {p0}, Lcom/android/camera/ui/ZoomView;->access$200(Lcom/android/camera/ui/ZoomView;)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v9, p0}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 135
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 97
    :cond_6
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid size for partial region. Region: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    check-cast p1, [Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->doInBackground([Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 144
    iget-object p1, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/camera/ui/ZoomView;->access$800(Lcom/android/camera/ui/ZoomView;Z)V

    .line 145
    iget-object p0, p0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->this$0:Lcom/android/camera/ui/ZoomView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/ui/ZoomView;->access$902(Lcom/android/camera/ui/ZoomView;Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;)Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 52
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
