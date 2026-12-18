.class public Lcom/android/camera/ui/RoundRotateImageView;
.super Lcom/android/camera/ui/TwoStateImageView;
.source "RoundRotateImageView.java"

# interfaces
.implements Lcom/android/camera/ui/Rotatable;


# static fields
.field private static final ANIMATION_SPEED:I = 0x10e

.field private static final TAG:Ljava/lang/String; = "RotateImageView"


# instance fields
.field private mAnimationEndTime:J

.field private mAnimationStartTime:J

.field private mBitmapShader:Landroid/graphics/BitmapShader;

.field private mBorderRadius:I

.field private mClockwise:Z

.field private mCurrentDegree:I

.field private mEnableAnimation:Z

.field private mNaturalPortrait:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mStartDegree:I

.field private mTargetDegree:I

.field private mThumb:Landroid/graphics/Bitmap;

.field private mThumbTransition:Landroid/graphics/drawable/TransitionDrawable;

.field private mThumbs:[Landroid/graphics/drawable/BitmapDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 74
    invoke-direct {p0, p1}, Lcom/android/camera/ui/TwoStateImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 51
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    .line 52
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mStartDegree:I

    .line 53
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    .line 55
    iput-boolean p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mClockwise:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 57
    iput-wide v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationStartTime:J

    .line 58
    iput-wide v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationEndTime:J

    .line 60
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 59
    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isDefaultToPortrait(Landroid/app/Activity;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mNaturalPortrait:Z

    const/16 v0, 0xc

    .line 62
    iput v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mBorderRadius:I

    .line 75
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mPaint:Landroid/graphics/Paint;

    .line 76
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/TwoStateImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 51
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    .line 52
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mStartDegree:I

    .line 53
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    .line 55
    iput-boolean p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mClockwise:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 57
    iput-wide v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationStartTime:J

    .line 58
    iput-wide v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationEndTime:J

    .line 60
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    .line 59
    invoke-static {p2}, Lcom/android/camera/util/CameraUtil;->isDefaultToPortrait(Landroid/app/Activity;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/camera/ui/RoundRotateImageView;->mNaturalPortrait:Z

    const/16 p2, 0xc

    .line 62
    iput p2, p0, Lcom/android/camera/ui/RoundRotateImageView;->mBorderRadius:I

    .line 68
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/RoundRotateImageView;->mPaint:Landroid/graphics/Paint;

    .line 69
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic access$002(Lcom/android/camera/ui/RoundRotateImageView;[Landroid/graphics/drawable/BitmapDrawable;)[Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/camera/ui/RoundRotateImageView;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mEnableAnimation:Z

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumb:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/drawable/TransitionDrawable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumbTransition:Landroid/graphics/drawable/TransitionDrawable;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/camera/ui/RoundRotateImageView;Landroid/graphics/drawable/TransitionDrawable;)Landroid/graphics/drawable/TransitionDrawable;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumbTransition:Landroid/graphics/drawable/TransitionDrawable;

    return-object p1
.end method

.method private isOrientationPortrait()Z
    .locals 3

    .line 85
    iget v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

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

    .line 91
    :goto_0
    iget-boolean p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mNaturalPortrait:Z

    if-eqz p0, :cond_1

    xor-int/lit8 p0, v0, 0x1

    return p0

    :cond_1
    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 129
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 132
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 133
    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    .line 134
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v1

    if-eqz v2, :cond_9

    if-nez v3, :cond_1

    goto/16 :goto_5

    .line 138
    :cond_1
    iget v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    iget v4, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    if-eq v1, v4, :cond_5

    .line 139
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    .line 140
    iget-wide v6, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationEndTime:J

    cmp-long v1, v4, v6

    if-gez v1, :cond_4

    .line 141
    iget-wide v6, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationStartTime:J

    sub-long/2addr v4, v6

    long-to-int v1, v4

    .line 142
    iget v4, p0, Lcom/android/camera/ui/RoundRotateImageView;->mStartDegree:I

    .line 143
    iget-boolean v5, p0, Lcom/android/camera/ui/RoundRotateImageView;->mClockwise:Z

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    neg-int v1, v1

    :goto_0
    mul-int/lit16 v1, v1, 0x10e

    div-int/lit16 v1, v1, 0x3e8

    add-int/2addr v4, v1

    if-ltz v4, :cond_3

    .line 144
    rem-int/lit16 v4, v4, 0x168

    goto :goto_1

    :cond_3
    rem-int/lit16 v4, v4, 0x168

    add-int/lit16 v4, v4, 0x168

    .line 145
    :goto_1
    iput v4, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    .line 146
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    goto :goto_2

    .line 148
    :cond_4
    iget v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    iput v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    .line 152
    :cond_5
    :goto_2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    .line 153
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v4

    .line 154
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v5

    .line 155
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v6

    .line 156
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result v7

    sub-int/2addr v7, v1

    sub-int/2addr v7, v5

    .line 157
    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result v5

    sub-int/2addr v5, v4

    sub-int/2addr v5, v6

    .line 159
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v6

    .line 162
    invoke-virtual {p0}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v8

    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-ne v8, v9, :cond_7

    .line 168
    invoke-direct {p0}, Lcom/android/camera/ui/RoundRotateImageView;->isOrientationPortrait()Z

    move-result v8

    if-eqz v8, :cond_6

    int-to-float v8, v7

    int-to-float v9, v2

    div-float/2addr v8, v9

    int-to-float v9, v5

    int-to-float v10, v3

    div-float/2addr v9, v10

    .line 169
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

    .line 171
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    :goto_3
    int-to-float v9, v7

    int-to-float v10, v5

    .line 172
    invoke-virtual {p1, v8, v8, v9, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 174
    :cond_7
    div-int/lit8 v7, v7, 0x2

    add-int/2addr v1, v7

    int-to-float v1, v1

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 175
    iget v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v1, v2

    .line 176
    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    neg-int v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 177
    iget-object v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumb:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    .line 178
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumb:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mBitmapShader:Landroid/graphics/BitmapShader;

    .line 179
    iget-object v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 180
    iput v7, p0, Lcom/android/camera/ui/RoundRotateImageView;->mBorderRadius:I

    int-to-float v0, v7

    int-to-float v1, v7

    int-to-float v2, v7

    .line 181
    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 183
    :cond_8
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 184
    :goto_4
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_9
    :goto_5
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 195
    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumb:Landroid/graphics/Bitmap;

    .line 196
    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumbs:[Landroid/graphics/drawable/BitmapDrawable;

    .line 197
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    .line 198
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 202
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 203
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 204
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 205
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 206
    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v0, v2

    .line 207
    invoke-static {p1, v1, v0}, Landroid/media/ThumbnailUtils;->extractThumbnail(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mThumb:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 210
    iput-boolean p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mEnableAnimation:Z

    .line 211
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    new-instance v0, Lcom/android/camera/ui/RoundRotateImageView$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/RoundRotateImageView$1;-><init>(Lcom/android/camera/ui/RoundRotateImageView;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setOrientation(IZ)V
    .locals 2

    .line 100
    iput-boolean p2, p0, Lcom/android/camera/ui/RoundRotateImageView;->mEnableAnimation:Z

    if-ltz p1, :cond_0

    .line 102
    rem-int/lit16 p1, p1, 0x168

    goto :goto_0

    :cond_0
    rem-int/lit16 p1, p1, 0x168

    add-int/lit16 p1, p1, 0x168

    .line 103
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    if-ne p1, v0, :cond_1

    return-void

    .line 105
    :cond_1
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    if-eqz p2, :cond_5

    .line 107
    iget p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mStartDegree:I

    .line 108
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationStartTime:J

    .line 110
    iget v0, p0, Lcom/android/camera/ui/RoundRotateImageView;->mTargetDegree:I

    iget v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    sub-int/2addr v0, v1

    if-ltz v0, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit16 v0, v0, 0x168

    :goto_1
    const/16 v1, 0xb4

    if-le v0, v1, :cond_3

    add-int/lit16 v0, v0, -0x168

    :cond_3
    if-ltz v0, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    .line 117
    :goto_2
    iput-boolean v1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mClockwise:Z

    .line 119
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    div-int/lit16 v0, v0, 0x10e

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mAnimationEndTime:J

    goto :goto_3

    .line 121
    :cond_5
    iput p1, p0, Lcom/android/camera/ui/RoundRotateImageView;->mCurrentDegree:I

    .line 124
    :goto_3
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method
