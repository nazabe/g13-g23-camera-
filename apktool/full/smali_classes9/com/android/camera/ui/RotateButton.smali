.class public Lcom/android/camera/ui/RotateButton;
.super Landroid/widget/Button;
.source "RotateButton.java"

# interfaces
.implements Lcom/android/camera/ui/Rotatable;


# static fields
.field private static final ANIMATION_SPEED:I = 0x10e

.field private static final ITEM_TEXT_SIZE:F = 11.7f

.field private static final MENU_TYPE_PREF:I = 0x0

.field private static final MENU_TYPE_VIEW:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_RotateButton"


# instance fields
.field private mAnimationEndTime:J

.field private mAnimationStartTime:J

.field private mClockwise:Z

.field private mCurrentDegree:I

.field private mEnableAnimation:Z

.field private mIconid:I

.field private mLastDegree:I

.field private mSelected:Z

.field private mStartDegree:I

.field private mTargetDegree:I

.field private mType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    .line 30
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mStartDegree:I

    .line 31
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    .line 32
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateButton;->mClockwise:Z

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateButton;->mEnableAnimation:Z

    const-wide/16 v1, 0x0

    .line 35
    iput-wide v1, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    .line 36
    iput-wide v1, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    .line 38
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mType:I

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mIconid:I

    .line 40
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateButton;->mSelected:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    .line 30
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mStartDegree:I

    .line 31
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    .line 32
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateButton;->mClockwise:Z

    const/4 p2, 0x1

    .line 34
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateButton;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    .line 36
    iput-wide v0, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    .line 38
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mType:I

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mIconid:I

    .line 40
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateButton;->mSelected:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 59
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    .line 30
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mStartDegree:I

    .line 31
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    .line 32
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateButton;->mClockwise:Z

    const/4 p2, 0x1

    .line 34
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateButton;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    .line 36
    iput-wide v0, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    .line 38
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mType:I

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mIconid:I

    .line 40
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateButton;->mSelected:Z

    return-void
.end method


# virtual methods
.method public setEnabled(Z)V
    .locals 0

    .line 104
    invoke-super {p0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 106
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setAlpha(F)V

    goto :goto_0

    :cond_0
    const p1, 0x3ecccccd    # 0.4f

    .line 108
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public setOrientation(IZ)V
    .locals 10

    .line 64
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateButton;->mEnableAnimation:Z

    const/16 v0, 0x168

    if-ltz p1, :cond_0

    .line 66
    rem-int/2addr p1, v0

    goto :goto_0

    :cond_0
    rem-int/2addr p1, v0

    add-int/2addr p1, v0

    .line 67
    :goto_0
    iget v1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    if-ne p1, v1, :cond_1

    return-void

    .line 70
    :cond_1
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    .line 71
    iget p1, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mStartDegree:I

    const/4 p1, 0x1

    const/16 v1, 0x10e

    if-eqz p2, :cond_5

    .line 73
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    .line 75
    iget p2, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    iget v4, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    sub-int/2addr p2, v4

    if-ltz p2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit16 p2, p2, 0x168

    :goto_1
    const/16 v4, 0xb4

    if-le p2, v4, :cond_3

    add-int/lit16 p2, p2, -0x168

    :cond_3
    if-ltz p2, :cond_4

    move v4, p1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    .line 80
    :goto_2
    iput-boolean v4, p0, Lcom/android/camera/ui/RotateButton;->mClockwise:Z

    .line 81
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    mul-int/lit16 p2, p2, 0x3e8

    div-int/2addr p2, v1

    int-to-long v4, p2

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    goto :goto_3

    :cond_5
    const-wide/16 v2, 0x0

    .line 83
    iput-wide v2, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    .line 84
    iput-wide v2, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    .line 86
    :goto_3
    iget p2, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    add-int/lit16 v2, p2, 0x168

    iget v3, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    iget v4, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    sub-int/2addr v3, v4

    sub-int/2addr v2, v3

    rem-int/2addr v2, v0

    sub-int/2addr p2, v2

    .line 87
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-ne p2, v1, :cond_7

    if-ne v2, v1, :cond_6

    const/16 p2, -0x5a

    move v2, p2

    goto :goto_4

    :cond_6
    move v2, v0

    .line 91
    :cond_7
    :goto_4
    new-instance p2, Landroid/view/animation/RotateAnimation;

    iget v1, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    int-to-float v4, v1

    int-to-float v5, v2

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    move-object v3, p2

    invoke-direct/range {v3 .. v9}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    .line 92
    iget-wide v3, p0, Lcom/android/camera/ui/RotateButton;->mAnimationEndTime:J

    iget-wide v5, p0, Lcom/android/camera/ui/RotateButton;->mAnimationStartTime:J

    sub-long/2addr v3, v5

    invoke-virtual {p2, v3, v4}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 93
    invoke-virtual {p2, p1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 94
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 95
    invoke-virtual {p2, p1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 96
    invoke-virtual {p0, p2}, Landroid/widget/Button;->startAnimation(Landroid/view/animation/Animation;)V

    .line 97
    iget p1, p0, Lcom/android/camera/ui/RotateButton;->mTargetDegree:I

    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mCurrentDegree:I

    add-int/2addr v2, v0

    .line 98
    rem-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/ui/RotateButton;->mLastDegree:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/android/camera/ui/RotateButton;->mType:I

    return-void
.end method
