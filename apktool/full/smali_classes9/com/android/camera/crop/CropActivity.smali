.class public Lcom/android/camera/crop/CropActivity;
.super Landroid/app/Activity;
.source "CropActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/crop/CropActivity$LoadBitmapTask;,
        Lcom/android/camera/crop/CropActivity$BitmapIOTask;
    }
.end annotation


# static fields
.field public static final CROP_ACTION:Ljava/lang/String; = "com.android.camera.action.CROP"

.field private static final DEFAULT_COMPRESS_QUALITY:I = 0x5a

.field private static final DO_EXTRA_OUTPUT:I = 0x4

.field private static final DO_RETURN_DATA:I = 0x2

.field private static final DO_SET_WALLPAPER:I = 0x1

.field private static final FLAG_CHECK:I = 0x7

.field private static final LOGTAG:Ljava/lang/String; = "CropActivity"

.field public static final MAX_BMAP_IN_INTENT:I = 0xb71b0

.field private static final SELECT_PICTURE:I = 0x1


# instance fields
.field private finalIOGuard:Z

.field private mCropExtras:Lcom/android/camera/crop/CropExtras;

.field private mCropView:Lcom/android/camera/crop/CropView;

.field private mLoadBitmapTask:Lcom/android/camera/crop/CropActivity$LoadBitmapTask;

.field private mOriginalBitmap:Landroid/graphics/Bitmap;

.field private mOriginalBounds:Landroid/graphics/RectF;

.field private mOriginalRotation:I

.field private mOutputX:I

.field private mOutputY:I

.field private mSaveButton:Landroid/view/View;

.field private mSourceUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    .line 61
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mLoadBitmapTask:Lcom/android/camera/crop/CropActivity$LoadBitmapTask;

    const/4 v1, 0x0

    .line 63
    iput v1, p0, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    .line 64
    iput v1, p0, Lcom/android/camera/crop/CropActivity;->mOutputY:I

    .line 65
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    .line 66
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBounds:Landroid/graphics/RectF;

    .line 67
    iput v1, p0, Lcom/android/camera/crop/CropActivity;->mOriginalRotation:I

    .line 68
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mSourceUri:Landroid/net/Uri;

    .line 69
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    .line 70
    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mSaveButton:Landroid/view/View;

    .line 71
    iput-boolean v1, p0, Lcom/android/camera/crop/CropActivity;->finalIOGuard:Z

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/crop/CropActivity;)I
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->getScreenImageSize()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/android/camera/crop/CropActivity;Landroid/graphics/Bitmap;Landroid/graphics/RectF;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/crop/CropActivity;->doneLoadBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;I)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/camera/crop/CropActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    return p0
.end method

.method static synthetic access$202(Lcom/android/camera/crop/CropActivity;I)I
    .locals 0

    .line 57
    iput p1, p0, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/crop/CropActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/android/camera/crop/CropActivity;->mOutputY:I

    return p0
.end method

.method static synthetic access$302(Lcom/android/camera/crop/CropActivity;I)I
    .locals 0

    .line 57
    iput p1, p0, Lcom/android/camera/crop/CropActivity;->mOutputY:I

    return p1
.end method

.method static synthetic access$400(Lcom/android/camera/crop/CropActivity;ZLandroid/content/Intent;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/android/camera/crop/CropActivity;->doneBitmapIO(ZLandroid/content/Intent;)V

    return-void
.end method

.method private cannotLoadImage()V
    .locals 2

    const v0, 0x7f120109

    .line 223
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 224
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 225
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected static convertExtensionToCompressFormat(Ljava/lang/String;)Landroid/graphics/Bitmap$CompressFormat;
    .locals 1

    const-string v0, "png"

    .line 658
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    goto :goto_0

    :cond_0
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    :goto_0
    return-object p0
.end method

.method private done()V
    .locals 0

    .line 597
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private doneBitmapIO(ZLandroid/content/Intent;)V
    .locals 2

    const v0, 0x7f0901c8

    .line 328
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    .line 329
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 331
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 333
    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 335
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->done()V

    return-void
.end method

.method private doneLoadBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;I)V
    .locals 3

    const v0, 0x7f0901c8

    .line 184
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    .line 185
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 186
    iput-object p1, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    .line 187
    iput-object p2, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBounds:Landroid/graphics/RectF;

    .line 188
    iput p3, p0, Lcom/android/camera/crop/CropActivity;->mOriginalRotation:I

    if-eqz p1, :cond_3

    .line 189
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    if-eqz p2, :cond_3

    .line 190
    new-instance p2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-direct {p2, v2, v2, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 191
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    invoke-virtual {v0, p1, p2, p2, p3}, Lcom/android/camera/crop/CropView;->initialize(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    .line 192
    iget-object p1, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    if-eqz p1, :cond_2

    .line 193
    invoke-virtual {p1}, Lcom/android/camera/crop/CropExtras;->getAspectX()I

    move-result p1

    .line 194
    iget-object p2, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {p2}, Lcom/android/camera/crop/CropExtras;->getAspectY()I

    move-result p2

    .line 195
    iget-object p3, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {p3}, Lcom/android/camera/crop/CropExtras;->getOutputX()I

    move-result p3

    iput p3, p0, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    .line 196
    iget-object p3, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {p3}, Lcom/android/camera/crop/CropExtras;->getOutputY()I

    move-result p3

    iput p3, p0, Lcom/android/camera/crop/CropActivity;->mOutputY:I

    .line 197
    iget v0, p0, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    if-lez v0, :cond_0

    if-lez p3, :cond_0

    .line 198
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    int-to-float v0, v0

    int-to-float p3, p3

    invoke-virtual {v1, v0, p3}, Lcom/android/camera/crop/CropView;->applyAspect(FF)V

    .line 201
    :cond_0
    iget-object p3, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {p3}, Lcom/android/camera/crop/CropExtras;->getSpotlightX()F

    move-result p3

    .line 202
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropExtras;->getSpotlightY()F

    move-result v0

    cmpl-float v1, p3, v2

    if-lez v1, :cond_1

    cmpl-float v1, v0, v2

    if-lez v1, :cond_1

    .line 204
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    invoke-virtual {v1, p3, v0}, Lcom/android/camera/crop/CropView;->setWallpaperSpotlight(FF)V

    :cond_1
    if-lez p1, :cond_2

    if-lez p2, :cond_2

    .line 207
    iget-object p3, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {p3, p1, p2}, Lcom/android/camera/crop/CropView;->applyAspect(FF)V

    :cond_2
    const/4 p1, 0x1

    .line 210
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropActivity;->enableSave(Z)V

    goto :goto_0

    :cond_3
    const-string p1, "CropActivity"

    const-string p2, "could not load image for cropping"

    .line 212
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->cannotLoadImage()V

    .line 214
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 215
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->done()V

    :goto_0
    return-void
.end method

.method private enableSave(Z)V
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/android/camera/crop/CropActivity;->mSaveButton:Landroid/view/View;

    if-eqz p0, :cond_0

    .line 126
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method private getBitmapCrop(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 1

    .line 672
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropView;->getCrop()Landroid/graphics/RectF;

    move-result-object v0

    .line 673
    iget-object p0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    invoke-virtual {p0}, Lcom/android/camera/crop/CropView;->getPhoto()Landroid/graphics/RectF;

    move-result-object p0

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 678
    :cond_0
    invoke-static {v0, p0, p1}, Lcom/android/camera/crop/CropMath;->getScaledCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const-string p0, "CropActivity"

    const-string p1, "could not get crop"

    .line 675
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method protected static getCroppedImage(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Bitmap;
    .locals 4

    .line 601
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 602
    invoke-static {p1, p2, v0}, Lcom/android/camera/crop/CropMath;->getScaledCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 606
    :cond_0
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 607
    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 608
    iget p1, p2, Landroid/graphics/Rect;->left:I

    iget v0, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 609
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    .line 608
    invoke-static {p0, p1, v0, v1, p2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected static getDownsampledBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 3

    if-eqz p0, :cond_3

    .line 613
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x10

    if-lt p1, v0, :cond_3

    .line 617
    invoke-static {p0}, Lcom/android/camera/crop/CropMath;->getBitmapSize(Landroid/graphics/Bitmap;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-le v0, p1, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 620
    div-int/lit8 v0, v0, 0x4

    goto :goto_0

    .line 622
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    shr-int/2addr v0, v1

    .line 623
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    shr-int v1, v2, v1

    const/4 v2, 0x1

    .line 622
    invoke-static {p0, v0, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 628
    :cond_1
    invoke-static {p0}, Lcom/android/camera/crop/CropMath;->getBitmapSize(Landroid/graphics/Bitmap;)I

    move-result v0

    if-le v0, p1, :cond_2

    .line 629
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    shr-int/2addr p1, v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    shr-int/2addr v0, v2

    invoke-static {p0, p1, v0, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    :cond_2
    return-object p0

    .line 614
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Bad argument to getDownsampledBitmap()"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static getExtrasFromIntent(Landroid/content/Intent;)Lcom/android/camera/crop/CropExtras;
    .locals 14

    .line 638
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 640
    new-instance v13, Lcom/android/camera/crop/CropExtras;

    const-string v0, "outputX"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v0, "outputY"

    .line 641
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "scale"

    const/4 v4, 0x1

    .line 642
    invoke-virtual {p0, v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "scaleUpIfNeeded"

    .line 643
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    const-string v0, "aspectX"

    .line 644
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v0, "aspectY"

    .line 645
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const-string v0, "set-as-wallpaper"

    .line 646
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    const-string v0, "return-data"

    .line 647
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    const-string v0, "output"

    .line 648
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/net/Uri;

    const-string v0, "outputFormat"

    .line 649
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v0, "showWhenLocked"

    .line 650
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    const-string v0, "spotlightX"

    .line 651
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v12

    const-string v0, "spotlightY"

    .line 652
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result p0

    move-object v0, v13

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move v11, v12

    move v12, p0

    invoke-direct/range {v0 .. v12}, Lcom/android/camera/crop/CropExtras;-><init>(IIZIIZZLandroid/net/Uri;Ljava/lang/String;ZFF)V

    return-object v13

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method protected static getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "jpg"

    if-nez p0, :cond_0

    move-object p0, v0

    .line 665
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "png"

    .line 666
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "gif"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    move-object v0, v1

    :cond_2
    return-object v0
.end method

.method private getScreenImageSize()I
    .locals 1

    .line 159
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 160
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 161
    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private startBitmapIO(ILandroid/graphics/Bitmap;Landroid/net/Uri;Landroid/net/Uri;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;I)V
    .locals 13

    move-object v1, p0

    if-eqz p5, :cond_3

    if-eqz p6, :cond_3

    if-eqz p2, :cond_3

    .line 308
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eqz v0, :cond_3

    .line 309
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_3

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_3

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_3

    .line 310
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    and-int/lit8 v0, p1, 0x7

    if-nez v0, :cond_1

    return-void

    :cond_1
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_2

    const v0, 0x7f120842

    const/4 v2, 0x1

    .line 317
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_2
    const v0, 0x7f0901c8

    .line 320
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    .line 321
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 322
    new-instance v12, Lcom/android/camera/crop/CropActivity$BitmapIOTask;

    iget v10, v1, Lcom/android/camera/crop/CropActivity;->mOutputX:I

    iget v11, v1, Lcom/android/camera/crop/CropActivity;->mOutputY:I

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p8

    move v5, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v11}, Lcom/android/camera/crop/CropActivity$BitmapIOTask;-><init>(Lcom/android/camera/crop/CropActivity;Landroid/net/Uri;Landroid/net/Uri;Ljava/lang/String;ILandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;III)V

    .line 324
    filled-new-array {p2}, [Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_3
    :goto_0
    return-void
.end method

.method private startLoadBitmap(Landroid/net/Uri;)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 169
    invoke-direct {p0, v0}, Lcom/android/camera/crop/CropActivity;->enableSave(Z)V

    const v1, 0x7f0901c8

    .line 170
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 171
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 172
    new-instance v0, Lcom/android/camera/crop/CropActivity$LoadBitmapTask;

    invoke-direct {v0, p0}, Lcom/android/camera/crop/CropActivity$LoadBitmapTask;-><init>(Lcom/android/camera/crop/CropActivity;)V

    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mLoadBitmapTask:Lcom/android/camera/crop/CropActivity$LoadBitmapTask;

    .line 173
    filled-new-array {p1}, [Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 175
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->cannotLoadImage()V

    .line 176
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->done()V

    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 150
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/crop/CropActivity;->mSourceUri:Landroid/net/Uri;

    .line 151
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropActivity;->startLoadBitmap(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 140
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 141
    iget-object p0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    invoke-virtual {p0}, Lcom/android/camera/crop/CropView;->configChanged()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 94
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 95
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 96
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 97
    invoke-static {p1}, Lcom/android/camera/crop/CropActivity;->getExtrasFromIntent(Landroid/content/Intent;)Lcom/android/camera/crop/CropExtras;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Lcom/android/camera/crop/CropExtras;->getShowWhenLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x80000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    :cond_0
    const v0, 0x7f0c0035

    .line 102
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0900de

    .line 103
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/camera/crop/CropView;

    iput-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropView:Lcom/android/camera/crop/CropView;

    .line 105
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x10

    .line 107
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayOptions(I)V

    const v1, 0x7f0c0034

    .line 108
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setCustomView(I)V

    .line 110
    invoke-virtual {v0}, Landroid/app/ActionBar;->getCustomView()Landroid/view/View;

    move-result-object v0

    .line 111
    new-instance v1, Lcom/android/camera/crop/CropActivity$1;

    invoke-direct {v1, p0}, Lcom/android/camera/crop/CropActivity$1;-><init>(Lcom/android/camera/crop/CropActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 119
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/crop/CropActivity;->mSourceUri:Landroid/net/Uri;

    .line 120
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropActivity;->startLoadBitmap(Landroid/net/Uri;)V

    :cond_2
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mLoadBitmapTask:Lcom/android/camera/crop/CropActivity$LoadBitmapTask;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 133
    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 135
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected startFinishOutput()V
    .locals 14

    .line 263
    iget-boolean v0, p0, Lcom/android/camera/crop/CropActivity;->finalIOGuard:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 266
    iput-boolean v0, p0, Lcom/android/camera/crop/CropActivity;->finalIOGuard:Z

    const/4 v0, 0x0

    .line 268
    invoke-direct {p0, v0}, Lcom/android/camera/crop/CropActivity;->enableSave(Z)V

    .line 271
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    if-eqz v1, :cond_4

    .line 272
    invoke-virtual {v1}, Lcom/android/camera/crop/CropExtras;->getExtraOutput()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 273
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {v1}, Lcom/android/camera/crop/CropExtras;->getExtraOutput()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v3, 0x4

    goto :goto_0

    :cond_1
    move v3, v0

    goto :goto_0

    :cond_2
    move v3, v0

    move-object v1, v2

    .line 278
    :goto_0
    iget-object v4, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {v4}, Lcom/android/camera/crop/CropExtras;->getSetAsWallpaper()Z

    move-result v4

    if-eqz v4, :cond_3

    or-int/lit8 v3, v3, 0x1

    .line 281
    :cond_3
    iget-object v4, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    invoke-virtual {v4}, Lcom/android/camera/crop/CropExtras;->getReturnData()Z

    move-result v4

    if-eqz v4, :cond_5

    or-int/lit8 v3, v3, 0x2

    goto :goto_1

    :cond_4
    move v3, v0

    move-object v1, v2

    :cond_5
    :goto_1
    if-nez v3, :cond_6

    .line 286
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mSourceUri:Landroid/net/Uri;

    invoke-static {p0, v1}, Lcom/android/camera/crop/SaveImage;->makeAndInsertUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_6

    or-int/lit8 v3, v3, 0x4

    :cond_6
    move-object v8, v1

    move v5, v3

    and-int/lit8 v1, v5, 0x7

    if-eqz v1, :cond_8

    .line 291
    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    .line 292
    new-instance v10, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-direct {v10, v3, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 293
    invoke-direct {p0, v10}, Lcom/android/camera/crop/CropActivity;->getBitmapCrop(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v9

    .line 294
    iget-object v6, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBitmap:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/android/camera/crop/CropActivity;->mSourceUri:Landroid/net/Uri;

    iget-object v11, p0, Lcom/android/camera/crop/CropActivity;->mOriginalBounds:Landroid/graphics/RectF;

    .line 296
    iget-object v0, p0, Lcom/android/camera/crop/CropActivity;->mCropExtras:Lcom/android/camera/crop/CropExtras;

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0}, Lcom/android/camera/crop/CropExtras;->getOutputFormat()Ljava/lang/String;

    move-result-object v2

    :goto_2
    move-object v12, v2

    iget v13, p0, Lcom/android/camera/crop/CropActivity;->mOriginalRotation:I

    move-object v4, p0

    .line 294
    invoke-direct/range {v4 .. v13}, Lcom/android/camera/crop/CropActivity;->startBitmapIO(ILandroid/graphics/Bitmap;Landroid/net/Uri;Landroid/net/Uri;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;I)V

    return-void

    .line 299
    :cond_8
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 300
    invoke-direct {p0}, Lcom/android/camera/crop/CropActivity;->done()V

    return-void
.end method
