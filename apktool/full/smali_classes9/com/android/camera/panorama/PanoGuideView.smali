.class public Lcom/android/camera/panorama/PanoGuideView;
.super Landroid/view/View;
.source "PanoGuideView.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "DrawAllocation"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PanoGuideView"


# instance fields
.field private b:Landroid/graphics/Bitmap;

.field private mDestroy:Z

.field private mMarginLeft:I

.field private mMarginTop:I

.field private mPanoPreViewHeight:I

.field private mPanoPreViewWidth:I

.field private mPreHeight:I

.field private mPreWidth:I

.field private mProductType:I

.field private mRightToLeft:Z

.field private mScrnHeight:I

.field private mScrnWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/android/camera/panorama/PanoGuideView;->mProductType:I

    .line 46
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoGuideView;->mDestroy:Z

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/android/camera/panorama/PanoGuideView;->b:Landroid/graphics/Bitmap;

    .line 43
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoGuideView;->mRightToLeft:Z

    return-void
.end method

.method private clearShakeAnimation()V
    .locals 0

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private initParameter()V
    .locals 2

    .line 104
    iget v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreHeight:I

    iput v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewHeight:I

    .line 105
    iget v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreWidth:I

    iput v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewWidth:I

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "panoguide mPanoPreViewHeight = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " width = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PanoGuideView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0066

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mProductType:I

    return-void
.end method


# virtual methods
.method public init()V
    .locals 7

    .line 65
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08018b

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/panorama/PanoGuideView;->b:Landroid/graphics/Bitmap;

    .line 66
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 67
    iget-object v2, p0, Lcom/android/camera/panorama/PanoGuideView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 68
    iget-object v2, p0, Lcom/android/camera/panorama/PanoGuideView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 69
    iget-boolean v2, p0, Lcom/android/camera/panorama/PanoGuideView;->mRightToLeft:Z

    if-eqz v2, :cond_0

    const-string v2, "PanoGuideView"

    const-string v3, "right 2 left"

    .line 70
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0x15

    .line 71
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 73
    :cond_0
    iget v2, p0, Lcom/android/camera/panorama/PanoGuideView;->mMarginTop:I

    iget v3, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewHeight:I

    iget v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 74
    iget v2, p0, Lcom/android/camera/panorama/PanoGuideView;->mMarginLeft:I

    iget v3, p0, Lcom/android/camera/panorama/PanoGuideView;->mPanoPreViewWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreWidth:I

    int-to-double v3, v3

    const-wide v5, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v3, v5

    double-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 75
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mDestroy:Z

    if-nez v0, :cond_0

    .line 50
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoGuideView;->clearShakeAnimation()V

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/android/camera/panorama/PanoGuideView;->mDestroy:Z

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "PanoGuideView"

    const-string v1, "onDraw() ============> "

    .line 81
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/android/camera/panorama/PanoGuideView;->b:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setPreviewRightToLeft(Z)V
    .locals 0

    .line 112
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoGuideView;->mRightToLeft:Z

    return-void
.end method

.method public setPreviewSize(IIIIIIZZ)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/android/camera/panorama/PanoGuideView;->mScrnWidth:I

    .line 94
    iput p2, p0, Lcom/android/camera/panorama/PanoGuideView;->mScrnHeight:I

    .line 95
    iput p3, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreWidth:I

    .line 96
    iput p4, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreHeight:I

    .line 97
    iput p5, p0, Lcom/android/camera/panorama/PanoGuideView;->mMarginTop:I

    .line 98
    iput p6, p0, Lcom/android/camera/panorama/PanoGuideView;->mMarginLeft:I

    .line 99
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PanoGuideView Width="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoGuideView;->mScrnWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " Height="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoGuideView;->mScrnHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mPreWidth= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mPreHeight"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoGuideView;->mPreHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PanoGuideView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoGuideView;->initParameter()V

    return-void
.end method
