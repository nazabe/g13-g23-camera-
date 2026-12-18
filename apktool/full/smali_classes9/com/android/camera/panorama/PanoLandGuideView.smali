.class public Lcom/android/camera/panorama/PanoLandGuideView;
.super Landroid/view/View;
.source "PanoLandGuideView.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "DrawAllocation"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PanoLandGuideView"


# instance fields
.field private b:Landroid/graphics/Bitmap;

.field private mDestroy:Z

.field private mFlashValue:I

.field private mHalfOfScreenWidth:I

.field private mLayoutHeight:I

.field private mLayoutWidth:I

.field private mLeftMargin:I

.field private mLeftOffset:I

.field private mPanoPreViewHeight:I

.field private mPanoPreViewWidth:I

.field private mPreHeight:I

.field private mPreWidth:I

.field private mProductType:I

.field private mRect:Landroid/graphics/Rect;

.field private mRightToLeft:Z

.field private mScrnHeight:I

.field private mScrnWidth:I

.field private mStartPointX:I

.field private mStartPointY:I

.field private mSupport5m:Z

.field private mTopMargin:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x438

    .line 32
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnWidth:I

    const/16 v0, 0x780

    .line 33
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnHeight:I

    .line 34
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreWidth:I

    const/16 p1, 0x5a0

    .line 35
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreHeight:I

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mSupport5m:Z

    const/16 v0, 0x64

    .line 38
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLayoutWidth:I

    .line 39
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLayoutHeight:I

    const/16 v0, 0xc8

    .line 40
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mTopMargin:I

    .line 41
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLeftMargin:I

    .line 42
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointX:I

    .line 43
    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointY:I

    .line 44
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mProductType:I

    .line 45
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLeftOffset:I

    .line 51
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mDestroy:Z

    .line 64
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mFlashValue:I

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->b:Landroid/graphics/Bitmap;

    .line 84
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mHalfOfScreenWidth:I

    .line 48
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mRightToLeft:Z

    return-void
.end method

.method private clearShakeAnimation()V
    .locals 0

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private drawArrow(Landroid/graphics/Canvas;)V
    .locals 0

    .line 0
    return-void
.end method

.method private initParameter()V
    .locals 2

    .line 134
    iget v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreWidth:I

    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewHeight:I

    .line 135
    iget v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreHeight:I

    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewWidth:I

    .line 136
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0066

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mProductType:I

    return-void
.end method


# virtual methods
.method public getStartOfX()I
    .locals 0

    .line 144
    iget p0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointX:I

    return p0
.end method

.method public getStartOfY()I
    .locals 0

    .line 147
    iget p0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointY:I

    return p0
.end method

.method public getValue()I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mFlashValue:I

    return p0
.end method

.method public init()V
    .locals 7

    .line 95
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080188

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->b:Landroid/graphics/Bitmap;

    .line 96
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 97
    iget-object v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 98
    iget-object v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 99
    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLayoutWidth:I

    .line 100
    iput v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLayoutHeight:I

    .line 101
    iget-boolean v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mRightToLeft:Z

    if-eqz v2, :cond_0

    const-string v2, "PanoLandGuideView"

    const-string v3, "right 2 left"

    .line 102
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0x15

    .line 103
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 105
    :cond_0
    iget v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mTopMargin:I

    iget v3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewHeight:I

    add-int/2addr v2, v3

    int-to-double v3, v3

    const-wide v5, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v3, v5

    double-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointY:I

    .line 106
    iget v3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLeftMargin:I

    iget v4, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewWidth:I

    iget v5, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mStartPointX:I

    .line 107
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 108
    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 109
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-instance v0, Landroid/graphics/Rect;

    iget v2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewWidth:I

    iget v3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPanoPreViewHeight:I

    const/4 v4, 0x0

    invoke-direct {v0, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Lcom/android/camera/panorama/PanoLandGuideView;->setRect(Landroid/graphics/Rect;)V

    .line 111
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 54
    iget-boolean v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mDestroy:Z

    if-nez v0, :cond_0

    .line 55
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoLandGuideView;->clearShakeAnimation()V

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mDestroy:Z

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "PanoLandGuideView"

    const-string v1, "onDraw() ============> "

    .line 116
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->b:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setPanoPreviewWidth(I)V
    .locals 0

    .line 86
    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mHalfOfScreenWidth:I

    return-void
.end method

.method public setPreviewRightToLeft(Z)V
    .locals 0

    .line 140
    iput-boolean p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mRightToLeft:Z

    return-void
.end method

.method public setPreviewSize(IIIIIIZ)V
    .locals 0

    .line 123
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnWidth:I

    .line 124
    iput p2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnHeight:I

    .line 125
    iput p3, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreWidth:I

    .line 126
    iput p4, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreHeight:I

    .line 127
    iput p5, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mTopMargin:I

    .line 128
    iput p6, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mLeftMargin:I

    .line 129
    iput-boolean p7, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mSupport5m:Z

    .line 130
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PanoGuideView Width="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " Height="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mScrnHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mPreWidth= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mPreHeight"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mPreHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PanoLandGuideView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-direct {p0}, Lcom/android/camera/panorama/PanoLandGuideView;->initParameter()V

    return-void
.end method

.method public setRect(Landroid/graphics/Rect;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mRect:Landroid/graphics/Rect;

    return-void
.end method

.method public setValue(I)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/android/camera/panorama/PanoLandGuideView;->mFlashValue:I

    return-void
.end method
