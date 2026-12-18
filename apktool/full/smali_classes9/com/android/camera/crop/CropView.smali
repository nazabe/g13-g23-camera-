.class public Lcom/android/camera/crop/CropView;
.super Landroid/view/View;
.source "CropView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/crop/CropView$Mode;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "CropView"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCropIndicator:Landroid/graphics/drawable/Drawable;

.field private mCropObj:Lcom/android/camera/crop/CropObject;

.field private mDashOffLength:F

.field private mDashOnLength:F

.field private mDirty:Z

.field private mDisplayMatrix:Landroid/graphics/Matrix;

.field private mDisplayMatrixInverse:Landroid/graphics/Matrix;

.field private mDoSpot:Z

.field private mImageBounds:Landroid/graphics/RectF;

.field private mIndicatorSize:I

.field private mMargin:I

.field private mMinSideSize:I

.field private mMovingBlock:Z

.field private mOverlayShadowColor:I

.field private mOverlayWPShadowColor:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPrevX:F

.field private mPrevY:F

.field private mRotation:I

.field private mScreenBounds:Landroid/graphics/RectF;

.field private mScreenCropBounds:Landroid/graphics/RectF;

.field private mScreenImageBounds:Landroid/graphics/RectF;

.field private mShadow:Landroid/graphics/drawable/NinePatchDrawable;

.field private mShadowBounds:Landroid/graphics/Rect;

.field private mShadowMargin:I

.field private mSpotX:F

.field private mSpotY:F

.field private mState:Lcom/android/camera/crop/CropView$Mode;

.field private mTouchTolerance:I

.field private mWPMarkerColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 82
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    .line 41
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenBounds:Landroid/graphics/RectF;

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    .line 44
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    const/4 v1, 0x0

    .line 53
    iput v1, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 54
    iput-boolean v1, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 55
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    .line 56
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    .line 57
    iput-boolean v1, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 60
    iput v0, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    .line 61
    iput v0, p0, Lcom/android/camera/crop/CropView;->mSpotX:F

    .line 62
    iput v0, p0, Lcom/android/camera/crop/CropView;->mSpotY:F

    .line 63
    iput-boolean v1, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    const/16 v0, 0xf

    .line 65
    iput v0, p0, Lcom/android/camera/crop/CropView;->mShadowMargin:I

    const/16 v0, 0x20

    .line 66
    iput v0, p0, Lcom/android/camera/crop/CropView;->mMargin:I

    const/high16 v0, -0x31000000

    .line 67
    iput v0, p0, Lcom/android/camera/crop/CropView;->mOverlayShadowColor:I

    const/high16 v0, 0x5f000000

    .line 68
    iput v0, p0, Lcom/android/camera/crop/CropView;->mOverlayWPShadowColor:I

    const v0, 0x7fffffff

    .line 69
    iput v0, p0, Lcom/android/camera/crop/CropView;->mWPMarkerColor:I

    const/16 v0, 0x5a

    .line 70
    iput v0, p0, Lcom/android/camera/crop/CropView;->mMinSideSize:I

    const/16 v0, 0x28

    .line 71
    iput v0, p0, Lcom/android/camera/crop/CropView;->mTouchTolerance:I

    const/high16 v0, 0x41a00000    # 20.0f

    .line 72
    iput v0, p0, Lcom/android/camera/crop/CropView;->mDashOnLength:F

    const/high16 v0, 0x41200000    # 10.0f

    .line 73
    iput v0, p0, Lcom/android/camera/crop/CropView;->mDashOffLength:F

    .line 79
    sget-object v0, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    .line 83
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropView;->setup(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 87
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    .line 41
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenBounds:Landroid/graphics/RectF;

    .line 42
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    .line 43
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    .line 44
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    .line 47
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    .line 50
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 54
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 55
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    .line 56
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    .line 57
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    const/4 p2, 0x0

    .line 59
    iput p2, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 60
    iput p2, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    .line 61
    iput p2, p0, Lcom/android/camera/crop/CropView;->mSpotX:F

    .line 62
    iput p2, p0, Lcom/android/camera/crop/CropView;->mSpotY:F

    .line 63
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    const/16 p2, 0xf

    .line 65
    iput p2, p0, Lcom/android/camera/crop/CropView;->mShadowMargin:I

    const/16 p2, 0x20

    .line 66
    iput p2, p0, Lcom/android/camera/crop/CropView;->mMargin:I

    const/high16 p2, -0x31000000

    .line 67
    iput p2, p0, Lcom/android/camera/crop/CropView;->mOverlayShadowColor:I

    const/high16 p2, 0x5f000000

    .line 68
    iput p2, p0, Lcom/android/camera/crop/CropView;->mOverlayWPShadowColor:I

    const p2, 0x7fffffff

    .line 69
    iput p2, p0, Lcom/android/camera/crop/CropView;->mWPMarkerColor:I

    const/16 p2, 0x5a

    .line 70
    iput p2, p0, Lcom/android/camera/crop/CropView;->mMinSideSize:I

    const/16 p2, 0x28

    .line 71
    iput p2, p0, Lcom/android/camera/crop/CropView;->mTouchTolerance:I

    const/high16 p2, 0x41a00000    # 20.0f

    .line 72
    iput p2, p0, Lcom/android/camera/crop/CropView;->mDashOnLength:F

    const/high16 p2, 0x41200000    # 10.0f

    .line 73
    iput p2, p0, Lcom/android/camera/crop/CropView;->mDashOffLength:F

    .line 79
    sget-object p2, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    .line 88
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropView;->setup(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 40
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    .line 41
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenBounds:Landroid/graphics/RectF;

    .line 42
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    .line 43
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    .line 44
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    .line 47
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    .line 50
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    const/4 p3, 0x0

    .line 53
    iput p3, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 54
    iput-boolean p3, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 55
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    .line 56
    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    .line 57
    iput-boolean p3, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    const/4 p2, 0x0

    .line 59
    iput p2, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 60
    iput p2, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    .line 61
    iput p2, p0, Lcom/android/camera/crop/CropView;->mSpotX:F

    .line 62
    iput p2, p0, Lcom/android/camera/crop/CropView;->mSpotY:F

    .line 63
    iput-boolean p3, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    const/16 p2, 0xf

    .line 65
    iput p2, p0, Lcom/android/camera/crop/CropView;->mShadowMargin:I

    const/16 p2, 0x20

    .line 66
    iput p2, p0, Lcom/android/camera/crop/CropView;->mMargin:I

    const/high16 p2, -0x31000000

    .line 67
    iput p2, p0, Lcom/android/camera/crop/CropView;->mOverlayShadowColor:I

    const/high16 p2, 0x5f000000

    .line 68
    iput p2, p0, Lcom/android/camera/crop/CropView;->mOverlayWPShadowColor:I

    const p2, 0x7fffffff

    .line 69
    iput p2, p0, Lcom/android/camera/crop/CropView;->mWPMarkerColor:I

    const/16 p2, 0x5a

    .line 70
    iput p2, p0, Lcom/android/camera/crop/CropView;->mMinSideSize:I

    const/16 p2, 0x28

    .line 71
    iput p2, p0, Lcom/android/camera/crop/CropView;->mTouchTolerance:I

    const/high16 p2, 0x41a00000    # 20.0f

    .line 72
    iput p2, p0, Lcom/android/camera/crop/CropView;->mDashOnLength:F

    const/high16 p2, 0x41200000    # 10.0f

    .line 73
    iput p2, p0, Lcom/android/camera/crop/CropView;->mDashOffLength:F

    .line 79
    sget-object p2, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    iput-object p2, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    .line 93
    invoke-direct {p0, p1}, Lcom/android/camera/crop/CropView;->setup(Landroid/content/Context;)V

    return-void
.end method

.method private bitCycleLeft(III)I
    .locals 1

    const/4 p0, 0x1

    shl-int v0, p0, p3

    sub-int/2addr v0, p0

    and-int p0, p1, v0

    .line 261
    rem-int/2addr p2, p3

    sub-int/2addr p3, p2

    shr-int p3, p0, p3

    shl-int/2addr p0, p2

    and-int/2addr p0, v0

    not-int p2, v0

    and-int/2addr p1, p2

    or-int/2addr p0, p1

    or-int/2addr p0, p3

    return p0
.end method

.method private clearDisplay()V
    .locals 1

    const/4 v0, 0x0

    .line 197
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    .line 198
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    .line 199
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private decode(IF)I
    .locals 2

    .line 274
    invoke-static {p2}, Lcom/android/camera/crop/CropMath;->constrainedRotation(F)I

    move-result p2

    const/16 v0, 0x5a

    const/4 v1, 0x4

    if-eq p2, v0, :cond_2

    const/16 v0, 0xb4

    if-eq p2, v0, :cond_1

    const/16 v0, 0x10e

    if-eq p2, v0, :cond_0

    return p1

    :cond_0
    const/4 p2, 0x3

    .line 281
    invoke-direct {p0, p1, p2, v1}, Lcom/android/camera/crop/CropView;->bitCycleLeft(III)I

    move-result p0

    return p0

    :cond_1
    const/4 p2, 0x2

    .line 279
    invoke-direct {p0, p1, p2, v1}, Lcom/android/camera/crop/CropView;->bitCycleLeft(III)I

    move-result p0

    return p0

    :cond_2
    const/4 p2, 0x1

    .line 277
    invoke-direct {p0, p1, p2, v1}, Lcom/android/camera/crop/CropView;->bitCycleLeft(III)I

    move-result p0

    return p0
.end method

.method private reset()V
    .locals 2

    const-string v0, "CropView"

    const-string v1, "crop reset called"

    .line 188
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    sget-object v0, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    const/4 v0, 0x0

    .line 190
    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    const/4 v0, 0x0

    .line 191
    iput v0, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 192
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 193
    invoke-direct {p0}, Lcom/android/camera/crop/CropView;->clearDisplay()V

    return-void
.end method

.method private setup(Landroid/content/Context;)V
    .locals 1

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f080172

    .line 98
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/NinePatchDrawable;

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mShadow:Landroid/graphics/drawable/NinePatchDrawable;

    const v0, 0x7f0800cb

    .line 99
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mCropIndicator:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f0700d0

    .line 100
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mIndicatorSize:I

    const v0, 0x7f070431

    .line 101
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mShadowMargin:I

    const v0, 0x7f0703e2

    .line 102
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mMargin:I

    const v0, 0x7f0700d1

    .line 103
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mMinSideSize:I

    const v0, 0x7f0700d2

    .line 104
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mTouchTolerance:I

    const v0, 0x7f060053

    .line 105
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mOverlayShadowColor:I

    const v0, 0x7f060054

    .line 106
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mOverlayWPShadowColor:I

    const v0, 0x7f060055

    .line 107
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mWPMarkerColor:I

    const v0, 0x7f0704dd

    .line 108
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/android/camera/crop/CropView;->mDashOnLength:F

    const v0, 0x7f0704de

    .line 109
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/android/camera/crop/CropView;->mDashOffLength:F

    return-void
.end method


# virtual methods
.method public applyAspect(FF)V
    .locals 3

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_3

    cmpg-float v0, p2, v0

    if-lez v0, :cond_3

    .line 232
    iget v0, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    if-gez v0, :cond_0

    neg-int v0, v0

    :cond_0
    rem-int/lit16 v0, v0, 0xb4

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_1

    move v2, p2

    move p2, p1

    move p1, v2

    .line 237
    :cond_1
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v0, p1, p2}, Lcom/android/camera/crop/CropObject;->setInnerAspectRatio(FF)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "CropView"

    const-string p2, "failed to set aspect ratio"

    .line 238
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 229
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Bad arguments to applyAspect"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public applyFreeAspect()V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropObject;->unsetAspectRatio()V

    .line 208
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public applyOriginalAspect()V
    .locals 5

    .line 212
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropObject;->getOuterBounds()Landroid/graphics/RectF;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 214
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v4, v1, v3

    if-lez v4, :cond_0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_0

    .line 216
    invoke-virtual {p0, v1, v2}, Lcom/android/camera/crop/CropView;->applyAspect(FF)V

    .line 217
    iget-object p0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p0, v0, v0}, Lcom/android/camera/crop/CropObject;->resetBoundsTo(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    goto :goto_0

    :cond_0
    const-string p0, "CropView"

    const-string v0, "failed to set aspect ratio original"

    .line 219
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public applySquareAspect()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 224
    invoke-virtual {p0, v0, v0}, Lcom/android/camera/crop/CropView;->applyAspect(FF)V

    return-void
.end method

.method protected configChanged()V
    .locals 1

    const/4 v0, 0x1

    .line 203
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    return-void
.end method

.method public getCrop()Landroid/graphics/RectF;
    .locals 0

    .line 131
    iget-object p0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p0}, Lcom/android/camera/crop/CropObject;->getInnerBounds()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getPhoto()Landroid/graphics/RectF;
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p0}, Lcom/android/camera/crop/CropObject;->getOuterBounds()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public initialize(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V
    .locals 1

    .line 113
    iput-object p1, p0, Lcom/android/camera/crop/CropView;->mBitmap:Landroid/graphics/Bitmap;

    .line 114
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    if-eqz p1, :cond_1

    .line 115
    invoke-virtual {p1}, Lcom/android/camera/crop/CropObject;->getInnerBounds()Landroid/graphics/RectF;

    move-result-object p1

    .line 116
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropObject;->getOuterBounds()Landroid/graphics/RectF;

    move-result-object v0

    if-ne p1, p2, :cond_0

    if-ne v0, p3, :cond_0

    .line 117
    iget p1, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    if-eq p1, p4, :cond_2

    .line 119
    :cond_0
    iput p4, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 120
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p1, p2, p3}, Lcom/android/camera/crop/CropObject;->resetBoundsTo(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 121
    invoke-direct {p0}, Lcom/android/camera/crop/CropView;->clearDisplay()V

    goto :goto_0

    .line 124
    :cond_1
    iput p4, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    .line 125
    new-instance p1, Lcom/android/camera/crop/CropObject;

    const/4 p4, 0x0

    invoke-direct {p1, p3, p2, p4}, Lcom/android/camera/crop/CropObject;-><init>(Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    iput-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    .line 126
    invoke-direct {p0}, Lcom/android/camera/crop/CropView;->clearDisplay()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 289
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 292
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 293
    iput-boolean v1, p0, Lcom/android/camera/crop/CropView;->mDirty:Z

    .line 294
    invoke-direct {p0}, Lcom/android/camera/crop/CropView;->clearDisplay()V

    .line 297
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v0, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    .line 298
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v0, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenBounds:Landroid/graphics/RectF;

    .line 299
    iget v2, p0, Lcom/android/camera/crop/CropView;->mMargin:I

    int-to-float v3, v2

    int-to-float v2, v2

    invoke-virtual {v0, v3, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 303
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    if-nez v0, :cond_2

    .line 304
    invoke-direct {p0}, Lcom/android/camera/crop/CropView;->reset()V

    .line 305
    new-instance v0, Lcom/android/camera/crop/CropObject;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    invoke-direct {v0, v2, v2, v1}, Lcom/android/camera/crop/CropObject;-><init>(Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    .line 309
    :cond_2
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    if-nez v0, :cond_6

    .line 310
    :cond_3
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    .line 311
    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 312
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mScreenBounds:Landroid/graphics/RectF;

    iget v5, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    invoke-static {v0, v2, v3, v5}, Lcom/android/camera/crop/CropDrawingUtils;->setImageToScreenMatrix(Landroid/graphics/Matrix;Landroid/graphics/RectF;Landroid/graphics/RectF;I)Z

    move-result v0

    const/4 v2, 0x0

    const-string v3, "CropView"

    if-nez v0, :cond_4

    const-string p1, "failed to get screen matrix"

    .line 314
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iput-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    return-void

    .line 318
    :cond_4
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    .line 319
    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 320
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget-object v5, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    invoke-virtual {v0, v5}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string p1, "could not invert display matrix"

    .line 321
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iput-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    return-void

    .line 326
    :cond_5
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/android/camera/crop/CropView;->mMinSideSize:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->mapRadius(F)F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/crop/CropObject;->setMinInnerSideSize(F)V

    .line 327
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/android/camera/crop/CropView;->mTouchTolerance:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->mapRadius(F)F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/camera/crop/CropObject;->setTouchTolerance(F)V

    .line 330
    :cond_6
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mImageBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 333
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 334
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/android/camera/crop/CropView;->mShadowMargin:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRadius(F)F

    move-result v0

    float-to-int v0, v0

    .line 335
    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 336
    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v0

    iget v5, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v0

    iget v6, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v0

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v7, v0

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 338
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mShadow:Landroid/graphics/drawable/NinePatchDrawable;

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mShadowBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/NinePatchDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 339
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mShadow:Landroid/graphics/drawable/NinePatchDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/NinePatchDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 342
    :cond_7
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 343
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 345
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget-object v5, p0, Lcom/android/camera/crop/CropView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 347
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Lcom/android/camera/crop/CropObject;->getInnerBounds(Landroid/graphics/RectF;)V

    .line 349
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 352
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    .line 353
    iget v0, p0, Lcom/android/camera/crop/CropView;->mOverlayShadowColor:I

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 355
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mScreenImageBounds:Landroid/graphics/RectF;

    invoke-static {p1, v10, v0, v3}, Lcom/android/camera/crop/CropDrawingUtils;->drawShadows(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 358
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    invoke-static {p1, v0}, Lcom/android/camera/crop/CropDrawingUtils;->drawCropRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    .line 359
    iget-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    if-nez v0, :cond_8

    .line 360
    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    invoke-static {p1, v0}, Lcom/android/camera/crop/CropDrawingUtils;->drawRuleOfThird(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    goto :goto_0

    .line 362
    :cond_8
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9}, Landroid/graphics/Paint;-><init>()V

    .line 363
    iget v0, p0, Lcom/android/camera/crop/CropView;->mWPMarkerColor:I

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 364
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 365
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 366
    new-instance v0, Landroid/graphics/DashPathEffect;

    const/4 v3, 0x2

    new-array v3, v3, [F

    iget v5, p0, Lcom/android/camera/crop/CropView;->mDashOnLength:F

    aput v5, v3, v1

    iget v1, p0, Lcom/android/camera/crop/CropView;->mDashOffLength:F

    add-float/2addr v5, v1

    aput v5, v3, v2

    invoke-direct {v0, v3, v4}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 368
    iget v0, p0, Lcom/android/camera/crop/CropView;->mOverlayWPShadowColor:I

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    iget-object v6, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    iget v7, p0, Lcom/android/camera/crop/CropView;->mSpotX:F

    iget v8, p0, Lcom/android/camera/crop/CropView;->mSpotY:F

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lcom/android/camera/crop/CropDrawingUtils;->drawWallpaperSelectionFrame(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/Paint;Landroid/graphics/Paint;)V

    .line 372
    :goto_0
    iget-object v1, p0, Lcom/android/camera/crop/CropView;->mCropIndicator:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Lcom/android/camera/crop/CropView;->mIndicatorSize:I

    iget-object v3, p0, Lcom/android/camera/crop/CropView;->mScreenCropBounds:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    .line 373
    invoke-virtual {v0}, Lcom/android/camera/crop/CropObject;->isFixedAspect()Z

    move-result v4

    iget-object v0, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v0}, Lcom/android/camera/crop/CropObject;->getSelectState()I

    move-result v0

    iget v5, p0, Lcom/android/camera/crop/CropView;->mRotation:I

    int-to-float v5, v5

    invoke-direct {p0, v0, v5}, Lcom/android/camera/crop/CropView;->decode(IF)I

    move-result v5

    move-object v0, p1

    .line 372
    invoke-static/range {v0 .. v5}, Lcom/android/camera/crop/CropDrawingUtils;->drawIndicators(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;ILandroid/graphics/RectF;ZI)V

    :cond_9
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 140
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 141
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 142
    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrix:Landroid/graphics/Matrix;

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/crop/CropView;->mDisplayMatrixInverse:Landroid/graphics/Matrix;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x2

    new-array v5, v4, [F

    const/4 v6, 0x0

    aput v0, v5, v6

    aput v1, v5, v3

    .line 148
    invoke-virtual {v2, v5}, Landroid/graphics/Matrix;->mapPoints([F)V

    aget v0, v5, v6

    aget v1, v5, v3

    .line 151
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_3

    if-eq p1, v3, :cond_2

    if-eq p1, v4, :cond_1

    goto :goto_0

    .line 172
    :cond_1
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    sget-object v2, Lcom/android/camera/crop/CropView$Mode;->MOVE:Lcom/android/camera/crop/CropView$Mode;

    if-ne p1, v2, :cond_5

    .line 173
    iget p1, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    sub-float p1, v0, p1

    .line 174
    iget v2, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    sub-float v2, v1, v2

    .line 175
    iget-object v4, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {v4, p1, v2}, Lcom/android/camera/crop/CropObject;->moveCurrentSelection(FF)Z

    .line 176
    iput v0, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 177
    iput v1, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    goto :goto_0

    .line 163
    :cond_2
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    sget-object v2, Lcom/android/camera/crop/CropView$Mode;->MOVE:Lcom/android/camera/crop/CropView$Mode;

    if-ne p1, v2, :cond_5

    .line 164
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p1, v6}, Lcom/android/camera/crop/CropObject;->selectEdge(I)Z

    .line 165
    iput-boolean v6, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 166
    iput v0, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 167
    iput v1, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    .line 168
    sget-object p1, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    iput-object p1, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    goto :goto_0

    .line 153
    :cond_3
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    sget-object v2, Lcom/android/camera/crop/CropView$Mode;->NONE:Lcom/android/camera/crop/CropView$Mode;

    if-ne p1, v2, :cond_5

    .line 154
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/crop/CropObject;->selectEdge(FF)Z

    move-result p1

    if-nez p1, :cond_4

    .line 155
    iget-object p1, p0, Lcom/android/camera/crop/CropView;->mCropObj:Lcom/android/camera/crop/CropObject;

    const/16 v2, 0x10

    invoke-virtual {p1, v2}, Lcom/android/camera/crop/CropObject;->selectEdge(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/crop/CropView;->mMovingBlock:Z

    .line 157
    :cond_4
    iput v0, p0, Lcom/android/camera/crop/CropView;->mPrevX:F

    .line 158
    iput v1, p0, Lcom/android/camera/crop/CropView;->mPrevY:F

    .line 159
    sget-object p1, Lcom/android/camera/crop/CropView$Mode;->MOVE:Lcom/android/camera/crop/CropView$Mode;

    iput-object p1, p0, Lcom/android/camera/crop/CropView;->mState:Lcom/android/camera/crop/CropView$Mode;

    .line 183
    :cond_5
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_6
    :goto_1
    return v3
.end method

.method public setWallpaperSpotlight(FF)V
    .locals 1

    .line 244
    iput p1, p0, Lcom/android/camera/crop/CropView;->mSpotX:F

    .line 245
    iput p2, p0, Lcom/android/camera/crop/CropView;->mSpotY:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    cmpl-float p1, p2, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    .line 247
    iput-boolean p1, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    :cond_0
    return-void
.end method

.method public unsetWallpaperSpotlight()V
    .locals 1

    const/4 v0, 0x0

    .line 252
    iput-boolean v0, p0, Lcom/android/camera/crop/CropView;->mDoSpot:Z

    return-void
.end method
