.class Lcom/android/camera/CameraActivity$CircularDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CircularDrawable"
.end annotation


# instance fields
.field private final mBitmapShader:Landroid/graphics/BitmapShader;

.field private mLength:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mRect:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;Landroid/graphics/Bitmap;)V
    .locals 9

    .line 1916
    iput-object p1, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1917
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 1918
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 1919
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0700a5

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 1920
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v0, p1, :cond_1

    .line 1921
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    if-le v7, v8, :cond_0

    int-to-float p1, p1

    int-to-float v0, v8

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    int-to-float v0, v7

    :goto_0
    div-float/2addr p1, v0

    .line 1928
    invoke-virtual {v5, p1, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    move-object v0, p2

    move v3, v7

    move v4, v8

    .line 1929
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    int-to-float v0, v7

    mul-float/2addr v0, p1

    float-to-int v7, v0

    int-to-float v0, v8

    mul-float/2addr v0, p1

    float-to-int v8, v0

    :cond_1
    const/4 p1, 0x0

    if-le v7, v8, :cond_2

    .line 1934
    iput v8, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mLength:I

    sub-int/2addr v7, v8

    .line 1935
    div-int/lit8 v7, v7, 0x2

    invoke-static {p2, v7, p1, v8, v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_1

    :cond_2
    if-ge v7, v8, :cond_3

    .line 1937
    iput v7, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mLength:I

    sub-int/2addr v8, v7

    .line 1938
    div-int/lit8 v8, v8, 0x2

    invoke-static {p2, p1, v8, v7, v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_1

    .line 1940
    :cond_3
    iput v7, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mLength:I

    .line 1943
    :goto_1
    new-instance p1, Landroid/graphics/BitmapShader;

    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, p2, v0, v0}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mBitmapShader:Landroid/graphics/BitmapShader;

    .line 1944
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mPaint:Landroid/graphics/Paint;

    .line 1945
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1956
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mRect:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    int-to-float v1, v3

    iget-object p0, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 0

    .line 1982
    iget p0, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mLength:I

    return p0
.end method

.method public getIntrinsicWidth()I
    .locals 0

    .line 1977
    iget p0, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mLength:I

    return p0
.end method

.method public getOpacity()I
    .locals 0

    .line 0
    const/4 p0, -0x3

    return p0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 0

    .line 1950
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 1951
    iput-object p1, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mRect:Landroid/graphics/Rect;

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 1967
    iget-object p0, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 1972
    iget-object p0, p0, Lcom/android/camera/CameraActivity$CircularDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
