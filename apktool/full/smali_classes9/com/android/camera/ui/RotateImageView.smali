.class public Lcom/android/camera/ui/RotateImageView;
.super Lcom/android/camera/ui/TwoStateImageView;
.source "RotateImageView.java"

# interfaces
.implements Lcom/android/camera/ui/Rotatable;


# static fields
.field private static final ANIMATION_SPEED:I = 0x10e

.field private static final TAG:Ljava/lang/String; = "RotateImageView"


# instance fields
.field private mAnimationEndTime:J

.field private mAnimationStartTime:J

.field private mClockwise:Z

.field private mCurrentDegree:I

.field private mEnableAnimation:Z

.field private mNaturalPortrait:Z

.field private mStartDegree:I

.field private mTargetDegree:I

.field private mThumb:Landroid/graphics/Bitmap;

.field private mThumbTransition:Landroid/graphics/drawable/TransitionDrawable;

.field private mThumbs:[Landroid/graphics/drawable/BitmapDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 63
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TwoStateImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    .line 48
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mStartDegree:I

    .line 49
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    .line 51
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mClockwise:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 53
    iput-wide v0, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationStartTime:J

    .line 54
    iput-wide v0, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationEndTime:J

    .line 56
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 55
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isDefaultToPortrait(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mNaturalPortrait:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/TwoStateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    .line 48
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mStartDegree:I

    .line 49
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    .line 51
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mClockwise:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mEnableAnimation:Z

    const-wide/16 p1, 0x0

    .line 53
    iput-wide p1, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationStartTime:J

    .line 54
    iput-wide p1, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationEndTime:J

    .line 56
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 55
    invoke-static {p1}, Lcom/android/camera/util/CameraUtil;->isDefaultToPortrait(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mNaturalPortrait:Z

    return-void
.end method

.method private isOrientationPortrait()Z
    .locals 3

    .line 71
    iget v0, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    rem-int/lit16 v0, v0, 0xb4

    const/16 v1, 0x2d

    const/4 v2, 0x1

    if-le v0, v1, :cond_0

    const/16 v1, 0x87

    if-ge v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 77
    :goto_0
    iget-boolean p0, p0, Lcom/android/camera/ui/RotateImageView;->mNaturalPortrait:Z

    if-eqz p0, :cond_1

    xor-int/lit8 p0, v0, 0x1

    return p0

    :cond_1
    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 116
    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 117
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 121
    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    .line 122
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v1

    if-eqz v2, :cond_8

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 126
    :cond_1
    iget v1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    iget v4, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    if-eq v1, v4, :cond_5

    .line 127
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    .line 128
    iget-wide v6, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationEndTime:J

    cmp-long v1, v4, v6

    if-gez v1, :cond_4

    .line 129
    iget-wide v6, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationStartTime:J

    sub-long/2addr v4, v6

    long-to-int v1, v4

    .line 130
    iget v4, p0, Lcom/android/camera/ui/RotateImageView;->mStartDegree:I

    .line 131
    iget-boolean v5, p0, Lcom/android/camera/ui/RotateImageView;->mClockwise:Z

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    neg-int v1, v1

    :goto_0
    mul-int/lit16 v1, v1, 0x10e

    div-int/lit16 v1, v1, 0x3e8

    add-int/2addr v4, v1

    if-ltz v4, :cond_3

    .line 132
    rem-int/lit16 v4, v4, 0x168

    goto :goto_1

    :cond_3
    rem-int/lit16 v4, v4, 0x168

    add-int/lit16 v4, v4, 0x168

    .line 133
    :goto_1
    iput v4, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    .line 134
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    goto :goto_2

    .line 136
    :cond_4
    iget v1, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    iput v1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    .line 140
    :cond_5
    :goto_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    .line 141
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v4

    .line 142
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v5

    .line 143
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v6

    .line 144
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result v7

    sub-int/2addr v7, v1

    sub-int/2addr v7, v5

    .line 145
    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result v5

    sub-int/2addr v5, v4

    sub-int/2addr v5, v6

    .line 147
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v6

    .line 150
    invoke-virtual {p0}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v8

    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-ne v8, v9, :cond_7

    .line 156
    invoke-direct {p0}, Lcom/android/camera/ui/RotateImageView;->isOrientationPortrait()Z

    move-result v8

    if-eqz v8, :cond_6

    int-to-float v8, v7

    int-to-float v9, v2

    div-float/2addr v8, v9

    int-to-float v9, v5

    int-to-float v10, v3

    div-float/2addr v9, v10

    .line 157
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    goto :goto_3

    :cond_6
    int-to-float v8, v5

    int-to-float v9, v2

    div-float/2addr v8, v9

    int-to-float v9, v7

    int-to-float v10, v3

    div-float/2addr v9, v10

    .line 159
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    :goto_3
    int-to-float v9, v7

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    int-to-float v11, v5

    div-float/2addr v11, v10

    .line 160
    invoke-virtual {p1, v8, v8, v9, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 162
    :cond_7
    div-int/lit8 v7, v7, 0x2

    add-int/2addr v1, v7

    int-to-float v1, v1

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 163
    iget p0, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int p0, v2

    .line 164
    div-int/lit8 p0, p0, 0x2

    int-to-float p0, p0

    neg-int v1, v3

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1, p0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 165
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 166
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_8
    :goto_4
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 4

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 177
    iput-object p1, p0, Lcom/android/camera/ui/RotateImageView;->mThumb:Landroid/graphics/Bitmap;

    .line 178
    iput-object p1, p0, Lcom/android/camera/ui/RotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    .line 179
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    .line 180
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 184
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 185
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 186
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 187
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 188
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v0, v2

    .line 189
    invoke-static {p1, v1, v0}, Landroid/media/ThumbnailUtils;->extractThumbnail(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RotateImageView;->mThumb:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 192
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateImageView;->mEnableAnimation:Z

    .line 193
    iget-object v0, p0, Lcom/android/camera/ui/RotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/drawable/BitmapDrawable;

    .line 194
    iput-object v0, p0, Lcom/android/camera/ui/RotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    .line 195
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/ui/RotateImageView;->mThumb:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 196
    iget-object v0, p0, Lcom/android/camera/ui/RotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "RotateImageView"

    const-string v1, "create new thumbs"

    .line 197
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object p0, p0, Lcom/android/camera/ui/RotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v0, p0, v2

    aput-object v0, p0, p1

    return-void
.end method

.method public setOrientation(IZ)V
    .locals 3

    .line 86
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateImageView;->mEnableAnimation:Z

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    move p1, v1

    :cond_0
    if-ltz p1, :cond_1

    .line 89
    rem-int/lit16 p1, p1, 0x168

    goto :goto_0

    :cond_1
    rem-int/lit16 p1, p1, 0x168

    add-int/lit16 p1, p1, 0x168

    .line 90
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    if-ne p1, v0, :cond_2

    return-void

    .line 92
    :cond_2
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    if-eqz p2, :cond_6

    .line 94
    iget p1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mStartDegree:I

    .line 95
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationStartTime:J

    .line 97
    iget v0, p0, Lcom/android/camera/ui/RotateImageView;->mTargetDegree:I

    iget v2, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    sub-int/2addr v0, v2

    if-ltz v0, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit16 v0, v0, 0x168

    :goto_1
    const/16 v2, 0xb4

    if-le v0, v2, :cond_4

    add-int/lit16 v0, v0, -0x168

    :cond_4
    if-ltz v0, :cond_5

    const/4 v1, 0x1

    .line 104
    :cond_5
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateImageView;->mClockwise:Z

    .line 106
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    div-int/lit16 v0, v0, 0x10e

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/camera/ui/RotateImageView;->mAnimationEndTime:J

    goto :goto_2

    .line 108
    :cond_6
    iput p1, p0, Lcom/android/camera/ui/RotateImageView;->mCurrentDegree:I

    .line 111
    :goto_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method
