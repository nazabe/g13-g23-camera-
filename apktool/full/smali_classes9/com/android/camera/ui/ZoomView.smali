.class public Lcom/android/camera/ui/ZoomView;
.super Landroid/widget/ImageView;
.source "ZoomView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ZoomView"


# instance fields
.field private mFullResImageHeight:I

.field private mFullResImageWidth:I

.field private mOrientation:I

.field private mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

.field private mRegionDecoder:Landroid/graphics/BitmapRegionDecoder;

.field private mUri:Landroid/net/Uri;

.field private mViewportHeight:I

.field private mViewportWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 150
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mViewportWidth:I

    .line 41
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mViewportHeight:I

    .line 151
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 152
    new-instance p1, Lcom/android/camera/ui/ZoomView$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/ZoomView$1;-><init>(Lcom/android/camera/ui/ZoomView;)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/ZoomView;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageWidth:I

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/ZoomView;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageHeight:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/ZoomView;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mOrientation:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/ZoomView;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mViewportWidth:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/ZoomView;I)I
    .locals 0

    .line 36
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mViewportWidth:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/ui/ZoomView;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mViewportHeight:I

    return p0
.end method

.method static synthetic access$402(Lcom/android/camera/ui/ZoomView;I)I
    .locals 0

    .line 36
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mViewportHeight:I

    return p1
.end method

.method static synthetic access$500(Lcom/android/camera/ui/ZoomView;II)I
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/ZoomView;->getSampleFactor(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/android/camera/ui/ZoomView;)Landroid/graphics/BitmapRegionDecoder;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/android/camera/ui/ZoomView;->mRegionDecoder:Landroid/graphics/BitmapRegionDecoder;

    return-object p0
.end method

.method static synthetic access$602(Lcom/android/camera/ui/ZoomView;Landroid/graphics/BitmapRegionDecoder;)Landroid/graphics/BitmapRegionDecoder;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView;->mRegionDecoder:Landroid/graphics/BitmapRegionDecoder;

    return-object p1
.end method

.method static synthetic access$700(Lcom/android/camera/ui/ZoomView;)Ljava/io/InputStream;
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/android/camera/ui/ZoomView;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/camera/ui/ZoomView;Z)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/android/camera/ui/ZoomView;->showPartiallyDecodedImage(Z)V

    return-void
.end method

.method static synthetic access$902(Lcom/android/camera/ui/ZoomView;Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;)Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    return-object p1
.end method

.method public static adjustToFitInBounds(Landroid/graphics/RectF;II)Landroid/graphics/RectF;
    .locals 4

    .line 202
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 203
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v1, p1

    cmpg-float p0, p0, v1

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x0

    if-gez p0, :cond_0

    .line 204
    div-int/lit8 p1, p1, 0x2

    int-to-float p0, p1

    iget p1, v0, Landroid/graphics/RectF;->left:F

    iget v1, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr p1, v1

    div-float/2addr p1, v2

    sub-float/2addr p0, p1

    goto :goto_0

    .line 206
    :cond_0
    iget p0, v0, Landroid/graphics/RectF;->left:F

    cmpl-float p1, p0, v3

    if-lez p1, :cond_1

    neg-float p0, p0

    goto :goto_0

    .line 208
    :cond_1
    iget p0, v0, Landroid/graphics/RectF;->right:F

    cmpg-float p1, p0, v1

    if-gez p1, :cond_2

    sub-float p0, v1, p0

    goto :goto_0

    :cond_2
    move p0, v3

    .line 213
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p1

    int-to-float v1, p2

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    .line 214
    div-int/lit8 p2, p2, 0x2

    int-to-float p1, p2

    iget p2, v0, Landroid/graphics/RectF;->top:F

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p2, v1

    div-float/2addr p2, v2

    sub-float/2addr p1, p2

    goto :goto_1

    .line 216
    :cond_3
    iget p1, v0, Landroid/graphics/RectF;->top:F

    cmpl-float p2, p1, v3

    if-lez p2, :cond_4

    neg-float p1, p1

    goto :goto_1

    .line 218
    :cond_4
    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p2, p1, v1

    if-gez p2, :cond_5

    sub-float p1, v1, p1

    goto :goto_1

    :cond_5
    move p1, v3

    :goto_1
    cmpl-float p2, p0, v3

    if-nez p2, :cond_6

    cmpl-float p2, p1, v3

    if-eqz p2, :cond_7

    .line 224
    :cond_6
    invoke-virtual {v0, p0, p1}, Landroid/graphics/RectF;->offset(FF)V

    :cond_7
    return-object v0
.end method

.method private decodeImageSize()V
    .locals 3

    .line 237
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 238
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 239
    invoke-direct {p0}, Lcom/android/camera/ui/ZoomView;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    .line 240
    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 242
    :try_start_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "ZoomView"

    const-string v2, "Failed to close input stream"

    .line 244
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    :goto_0
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput v1, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageWidth:I

    .line 247
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput v0, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageHeight:I

    return-void
.end method

.method private getInputStream()Ljava/io/InputStream;
    .locals 2

    .line 254
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/ZoomView;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 256
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "File not found at: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/ui/ZoomView;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ZoomView"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getSampleFactor(II)I
    .locals 2

    .line 270
    iget v0, p0, Lcom/android/camera/ui/ZoomView;->mViewportWidth:I

    int-to-float v0, v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 271
    iget p0, p0, Lcom/android/camera/ui/ZoomView;->mViewportHeight:I

    int-to-float p0, p0

    int-to-float p1, p2

    div-float/2addr p0, p1

    .line 273
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    div-float/2addr p1, p0

    float-to-int p0, p1

    const/4 p1, 0x1

    if-gt p0, p1, :cond_0

    return p1

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/16 v0, 0x20

    if-ge p2, v0, :cond_2

    add-int/lit8 v0, p2, 0x1

    shl-int v1, p1, v0

    if-le v1, p0, :cond_1

    shl-int p0, p1, p2

    goto :goto_1

    :cond_1
    move p2, v0

    goto :goto_0

    :cond_2
    :goto_1
    return p0
.end method

.method private showPartiallyDecodedImage(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 180
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 182
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x0

    .line 184
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    return-void
.end method

.method private startPartialDecodingTask(Landroid/graphics/RectF;)V
    .locals 2

    .line 231
    invoke-virtual {p0}, Lcom/android/camera/ui/ZoomView;->cancelPartialDecodingTask()V

    .line 232
    new-instance v0, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;-><init>(Lcom/android/camera/ui/ZoomView;Lcom/android/camera/ui/ZoomView$1;)V

    iput-object v0, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    .line 233
    filled-new-array {p1}, [Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public cancelPartialDecodingTask()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    const/16 v0, 0x8

    .line 190
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lcom/android/camera/ui/ZoomView;->mPartialDecodingTask:Lcom/android/camera/ui/ZoomView$DecodePartialBitmap;

    return-void
.end method

.method public loadBitmap(Landroid/net/Uri;ILandroid/graphics/RectF;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/android/camera/ui/ZoomView;->mUri:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 168
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView;->mUri:Landroid/net/Uri;

    .line 169
    iput p2, p0, Lcom/android/camera/ui/ZoomView;->mOrientation:I

    const/4 p1, 0x0

    .line 170
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageHeight:I

    .line 171
    iput p1, p0, Lcom/android/camera/ui/ZoomView;->mFullResImageWidth:I

    .line 172
    invoke-direct {p0}, Lcom/android/camera/ui/ZoomView;->decodeImageSize()V

    const/4 p1, 0x0

    .line 173
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView;->mRegionDecoder:Landroid/graphics/BitmapRegionDecoder;

    .line 175
    :cond_0
    invoke-direct {p0, p3}, Lcom/android/camera/ui/ZoomView;->startPartialDecodingTask(Landroid/graphics/RectF;)V

    return-void
.end method
