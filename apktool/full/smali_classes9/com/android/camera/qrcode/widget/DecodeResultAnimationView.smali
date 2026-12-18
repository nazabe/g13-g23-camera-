.class public Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;
.super Landroid/view/View;
.source "DecodeResultAnimationView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DecodeResultAnimationView"


# instance fields
.field mAlphaAnimator:Landroid/animation/ValueAnimator;

.field mAlphaNextAnimator:Landroid/animation/ValueAnimator;

.field private mAnimalDuration:I

.field private mCenterX:F

.field private mCenterY:F

.field private mContext:Landroid/content/Context;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private final mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field public mOnAnimationEndListener:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;

.field private mOrigBitmap:Landroid/graphics/Bitmap;

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintBorderColorStart:I

.field private mPaintColorEnd:I

.field private mRadiusEnd:F

.field private mRadiusStart:F

.field private mScaleAnimValue:F

.field private mScaleAnimValueEnd:F

.field mScaleAnimator:Landroid/animation/ValueAnimator;

.field private mStartX:F

.field private mStartY:F

.field mTranslateAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, p1, v0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 84
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x1f4

    .line 67
    iput p2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    .line 72
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mPaint:Landroid/graphics/Paint;

    .line 85
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mContext:Landroid/content/Context;

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f080085

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    const p2, 0x10c000e

    .line 88
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method static synthetic access$002(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;F)F
    .locals 0

    .line 49
    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterX:F

    return p1
.end method

.method static synthetic access$102(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;F)F
    .locals 0

    .line 49
    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterY:F

    return p1
.end method

.method static synthetic access$202(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;F)F
    .locals 0

    .line 49
    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimValue:F

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startNextAlphaAnimation()V

    return-void
.end method

.method private getBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 92
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 93
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1}, Landroid/graphics/Canvas;-><init>()V

    .line 94
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 95
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 96
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 97
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object p2
.end method

.method private getCenterX()F
    .locals 0

    .line 115
    iget p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterX:F

    return p0
.end method

.method private getCenterY()F
    .locals 0

    .line 119
    iget p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterY:F

    return p0
.end method

.method private getMinPointX([Lcom/google/zxing/ResultPoint;)F
    .locals 6

    .line 165
    array-length p0, p1

    new-array p0, p0, [F

    .line 166
    array-length v0, p1

    const/4 v1, 0x0

    if-lez v0, :cond_3

    .line 167
    array-length v0, p1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    .line 168
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v1

    .line 169
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v3

    goto :goto_0

    .line 170
    :cond_0
    array-length v0, p1

    const/4 v4, 0x3

    if-ne v0, v4, :cond_1

    .line 171
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v1

    .line 172
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v3

    .line 173
    aget-object v0, p1, v2

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v2

    goto :goto_0

    .line 174
    :cond_1
    array-length v0, p1

    const/4 v5, 0x4

    if-ne v0, v5, :cond_2

    .line 175
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v1

    .line 176
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v3

    .line 177
    aget-object v0, p1, v2

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v2

    .line 178
    aget-object v0, p1, v4

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v4

    goto :goto_0

    .line 180
    :cond_2
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v1

    .line 181
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    aput v0, p0, v3

    .line 185
    :cond_3
    :goto_0
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getX()F

    move-result v0

    .line 186
    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_5

    .line 187
    aget v2, p0, v1

    cmpg-float v3, v2, v0

    if-gez v3, :cond_4

    move v0, v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 191
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "getMinPointX  minX: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DecodeResultAnimationView"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private getMinPointY([Lcom/google/zxing/ResultPoint;)F
    .locals 6

    .line 197
    array-length p0, p1

    new-array p0, p0, [F

    .line 198
    array-length v0, p1

    const/4 v1, 0x0

    if-lez v0, :cond_3

    .line 199
    array-length v0, p1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    .line 200
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v1

    .line 201
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v3

    goto :goto_0

    .line 202
    :cond_0
    array-length v0, p1

    const/4 v4, 0x3

    if-ne v0, v4, :cond_1

    .line 203
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v1

    .line 204
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v3

    .line 205
    aget-object v0, p1, v2

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v2

    goto :goto_0

    .line 206
    :cond_1
    array-length v0, p1

    const/4 v5, 0x4

    if-ne v0, v5, :cond_2

    .line 207
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v1

    .line 208
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v3

    .line 209
    aget-object v0, p1, v2

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v2

    .line 210
    aget-object v0, p1, v4

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v4

    goto :goto_0

    .line 212
    :cond_2
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v1

    .line 213
    aget-object v0, p1, v3

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    aput v0, p0, v3

    .line 216
    :cond_3
    :goto_0
    aget-object v0, p1, v1

    invoke-virtual {v0}, Lcom/google/zxing/ResultPoint;->getY()F

    move-result v0

    .line 217
    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_5

    .line 218
    aget v2, p0, v1

    cmpg-float v3, v2, v0

    if-gez v3, :cond_4

    move v0, v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 222
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "getMinPointY  minY: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DecodeResultAnimationView"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private getRadiusStart([Lcom/google/zxing/ResultPoint;)F
    .locals 5

    if-eqz p1, :cond_3

    .line 141
    array-length p0, p1

    if-lez p0, :cond_3

    .line 142
    array-length p0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p0, v2, :cond_0

    .line 143
    aget-object p0, p1, v1

    aget-object p1, p1, v0

    invoke-static {p0, p1}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result p0

    goto :goto_1

    .line 145
    :cond_0
    array-length p0, p1

    const/4 v3, 0x3

    if-ne p0, v3, :cond_1

    .line 146
    aget-object p0, p1, v1

    aget-object v3, p1, v0

    invoke-static {p0, v3}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result p0

    .line 147
    aget-object v0, p1, v0

    aget-object v3, p1, v2

    invoke-static {v0, v3}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result v0

    .line 148
    aget-object v1, p1, v1

    aget-object p1, p1, v2

    invoke-static {v1, p1}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result p1

    add-float/2addr p0, v0

    add-float/2addr p0, p1

    const/high16 p1, 0x40400000    # 3.0f

    :goto_0
    div-float/2addr p0, p1

    goto :goto_1

    .line 150
    :cond_1
    array-length p0, p1

    const/4 v4, 0x4

    if-ne p0, v4, :cond_2

    .line 151
    aget-object p0, p1, v1

    aget-object v4, p1, v0

    invoke-static {p0, v4}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result p0

    .line 152
    aget-object v0, p1, v0

    aget-object v4, p1, v2

    invoke-static {v0, v4}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result v0

    .line 153
    aget-object v2, p1, v2

    aget-object v4, p1, v3

    invoke-static {v2, v4}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result v2

    .line 154
    aget-object v1, p1, v1

    aget-object p1, p1, v3

    invoke-static {v1, p1}, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F

    move-result p1

    add-float/2addr p0, v0

    add-float/2addr p0, v2

    add-float/2addr p0, p1

    const/high16 p1, 0x40800000    # 4.0f

    goto :goto_0

    :cond_2
    const/high16 p0, 0x42400000    # 48.0f

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private initStartRadiusAndStartPoint([Lcom/google/zxing/ResultPoint;)V
    .locals 2

    .line 134
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getRadiusStart([Lcom/google/zxing/ResultPoint;)F

    move-result v0

    iput v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusStart:F

    .line 135
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getMinPointX([Lcom/google/zxing/ResultPoint;)F

    move-result v0

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusStart:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartX:F

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getMinPointY([Lcom/google/zxing/ResultPoint;)F

    move-result p1

    iget v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusStart:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartY:F

    return-void
.end method

.method private startAlphaAnimation()V
    .locals 3

    .line 275
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 276
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    .line 277
    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$3;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$3;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 285
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$4;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 295
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 296
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 297
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method private startNextAlphaAnimation()V
    .locals 3

    .line 323
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 324
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    .line 325
    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$6;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 333
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 334
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 335
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3e99999a    # 0.3f
        0x0
    .end array-data
.end method

.method private startNextArgbAnimation()V
    .locals 4

    .line 301
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06002c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 302
    iget-object v2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 303
    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v0, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 305
    iget-object v3, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 306
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofArgb([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 307
    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$5;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 317
    iget p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    mul-int/lit8 p0, p0, 0x2

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 318
    new-instance p0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 319
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private startScaleAnimation()V
    .locals 4

    .line 260
    iget v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusEnd:F

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusStart:F

    div-float/2addr v0, v1

    iput v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimValueEnd:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v0, v1, v2

    .line 261
    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    .line 262
    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$2;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 269
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 270
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 271
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public dp2px(Landroid/content/Context;I)I
    .locals 0

    int-to-float p0, p2

    .line 358
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 104
    iget v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusStart:F

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 105
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getCenterX()F

    move-result v1

    int-to-float v0, v0

    sub-float/2addr v1, v0

    float-to-int v1, v1

    .line 106
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getCenterY()F

    move-result v2

    sub-float/2addr v2, v0

    float-to-int v2, v2

    .line 107
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getCenterX()F

    move-result v3

    add-float/2addr v3, v0

    float-to-int v3, v3

    .line 108
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->getCenterY()F

    move-result v4

    add-float/2addr v4, v0

    float-to-int v0, v4

    .line 110
    iget-object v4, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v1, v2, v3, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 111
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setAnimationEndListener(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mOnAnimationEndListener:Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$OnAnimationEndListener;

    return-void
.end method

.method public startAnimation([Lcom/google/zxing/ResultPoint;)V
    .locals 0

    .line 123
    invoke-direct {p0, p1}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->initStartRadiusAndStartPoint([Lcom/google/zxing/ResultPoint;)V

    .line 125
    iget-object p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mRadiusEnd:F

    .line 126
    iget p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartX:F

    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterX:F

    .line 127
    iget p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartY:F

    iput p1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mCenterY:F

    .line 128
    invoke-virtual {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startTransAnimation()V

    .line 129
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startScaleAnimation()V

    .line 130
    invoke-direct {p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->startAlphaAnimation()V

    return-void
.end method

.method public startTransAnimation()V
    .locals 8

    .line 228
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartX:F

    iget v2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartY:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 229
    new-instance v1, Landroid/graphics/PointF;

    const/high16 v2, 0x43b40000    # 360.0f

    const/high16 v3, 0x44480000    # 800.0f

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 230
    iget v2, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartX:F

    iget v3, v1, Landroid/graphics/PointF;->x:F

    .line 231
    iget v4, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mStartY:F

    iget v5, v1, Landroid/graphics/PointF;->y:F

    cmpl-float v6, v3, v2

    const/high16 v7, 0x40000000    # 2.0f

    if-lez v6, :cond_0

    sub-float/2addr v3, v2

    div-float/2addr v3, v7

    add-float/2addr v2, v3

    goto :goto_0

    :cond_0
    sub-float/2addr v2, v3

    div-float/2addr v2, v7

    add-float/2addr v2, v3

    :goto_0
    cmpl-float v3, v5, v4

    if-lez v3, :cond_1

    sub-float/2addr v5, v4

    div-float/2addr v5, v7

    add-float/2addr v4, v5

    goto :goto_1

    :cond_1
    sub-float/2addr v4, v5

    div-float/2addr v4, v7

    add-float/2addr v4, v5

    .line 242
    :goto_1
    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v2, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 244
    new-instance v2, Lcom/android/camera/qrcode/widget/BezierEvaluator;

    invoke-direct {v2, v3}, Lcom/android/camera/qrcode/widget/BezierEvaluator;-><init>(Landroid/graphics/PointF;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    .line 245
    iget v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAnimalDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 246
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 247
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$1;

    invoke-direct {v1, p0}, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView$1;-><init>(Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 256
    iget-object p0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public stopAnimation()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 341
    iput-object v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mTranslateAnimator:Landroid/animation/ValueAnimator;

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    .line 344
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 345
    iput-object v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mScaleAnimator:Landroid/animation/ValueAnimator;

    .line 347
    :cond_1
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    .line 348
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 349
    iput-object v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaAnimator:Landroid/animation/ValueAnimator;

    .line 351
    :cond_2
    iget-object v0, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_3

    .line 352
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 353
    iput-object v1, p0, Lcom/android/camera/qrcode/widget/DecodeResultAnimationView;->mAlphaNextAnimator:Landroid/animation/ValueAnimator;

    :cond_3
    return-void
.end method
