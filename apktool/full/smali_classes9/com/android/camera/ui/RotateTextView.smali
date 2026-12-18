.class public Lcom/android/camera/ui/RotateTextView;
.super Landroid/widget/TextView;
.source "RotateTextView.java"

# interfaces
.implements Lcom/android/camera/ui/Rotatable;


# static fields
.field private static final ANIMATION_SPEED:I = 0x10e

.field private static final ITEM_TEXT_SIZE:F = 11.7f

.field private static final MENU_TYPE_PREF:I = 0x0

.field private static final MENU_TYPE_VIEW:I = 0x1

.field private static final TAG:Ljava/lang/String; = "CAM_RotateTextView"


# instance fields
.field private mAnimationEndTime:J

.field private mAnimationStartTime:J

.field private mClockwise:Z

.field private mCurrentDegree:I

.field private mEnableAnimation:Z

.field private mIconid:I

.field private mSelected:Z

.field private mStartDegree:I

.field private mTargetDegree:I

.field private mType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 47
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 27
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mStartDegree:I

    .line 28
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateTextView;->mClockwise:Z

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextView;->mEnableAnimation:Z

    const-wide/16 v1, 0x0

    .line 31
    iput-wide v1, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationStartTime:J

    .line 32
    iput-wide v1, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationEndTime:J

    .line 34
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mType:I

    const/4 p1, -0x1

    .line 35
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mIconid:I

    .line 36
    iput-boolean v0, p0, Lcom/android/camera/ui/RotateTextView;->mSelected:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 27
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mStartDegree:I

    .line 28
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateTextView;->mClockwise:Z

    const/4 p2, 0x1

    .line 30
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateTextView;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 31
    iput-wide v0, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationStartTime:J

    .line 32
    iput-wide v0, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationEndTime:J

    .line 34
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mType:I

    const/4 p1, -0x1

    .line 35
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mIconid:I

    .line 36
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateTextView;->mSelected:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 27
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mStartDegree:I

    .line 28
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    .line 29
    iput-boolean p1, p0, Lcom/android/camera/ui/RotateTextView;->mClockwise:Z

    const/4 p2, 0x1

    .line 30
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateTextView;->mEnableAnimation:Z

    const-wide/16 v0, 0x0

    .line 31
    iput-wide v0, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationStartTime:J

    .line 32
    iput-wide v0, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationEndTime:J

    .line 34
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mType:I

    const/4 p1, -0x1

    .line 35
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mIconid:I

    .line 36
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateTextView;->mSelected:Z

    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 0

    .line 165
    invoke-super {p0}, Landroid/widget/TextView;->drawableStateChanged()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 124
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    .line 125
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    if-eqz v0, :cond_5

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 132
    :cond_0
    iget v2, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    iget v3, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    if-eq v2, v3, :cond_4

    .line 133
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    .line 134
    iget-wide v4, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationEndTime:J

    cmp-long v4, v2, v4

    if-gez v4, :cond_3

    .line 135
    iget-wide v4, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationStartTime:J

    sub-long/2addr v2, v4

    long-to-int v2, v2

    .line 136
    iget v3, p0, Lcom/android/camera/ui/RotateTextView;->mStartDegree:I

    iget-boolean v4, p0, Lcom/android/camera/ui/RotateTextView;->mClockwise:Z

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    neg-int v2, v2

    :goto_0
    mul-int/lit16 v2, v2, 0x10e

    div-int/lit16 v2, v2, 0x3e8

    add-int/2addr v3, v2

    if-ltz v3, :cond_2

    .line 137
    rem-int/lit16 v3, v3, 0x168

    goto :goto_1

    :cond_2
    rem-int/lit16 v3, v3, 0x168

    add-int/lit16 v3, v3, 0x168

    .line 138
    :goto_1
    iput v3, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 139
    invoke-virtual {p0}, Landroid/widget/TextView;->invalidate()V

    goto :goto_2

    .line 141
    :cond_3
    iget v2, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    iput v2, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 145
    :cond_4
    :goto_2
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v2

    .line 146
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v3

    .line 147
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v4

    .line 148
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v5

    .line 149
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result v6

    sub-int/2addr v6, v2

    sub-int/2addr v6, v4

    .line 150
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I

    move-result v4

    sub-int/2addr v4, v3

    sub-int/2addr v4, v5

    .line 152
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v5

    .line 154
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v2, v6

    int-to-float v2, v2

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 155
    iget v2, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v0, v0

    .line 156
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 157
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 158
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    :cond_5
    :goto_3
    const-string p0, "CAM_RotateTextView"

    const-string p1, "[onDraw]w == 0 || h == 0, return!"

    .line 128
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setContent(I)V
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 87
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 88
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v0, 0x0

    .line 89
    invoke-virtual {p0, v0, p1, v0, v0}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setContent(ILjava/lang/String;)V
    .locals 3

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_RotateTextView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 76
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0, p1, v0, v0}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 80
    :cond_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 170
    invoke-super {p0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 172
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    :cond_0
    const p1, 0x3ecccccd    # 0.4f

    .line 174
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public setOrientation(IZ)V
    .locals 2

    .line 96
    iput-boolean p2, p0, Lcom/android/camera/ui/RotateTextView;->mEnableAnimation:Z

    if-ltz p1, :cond_0

    .line 98
    rem-int/lit16 p1, p1, 0x168

    goto :goto_0

    :cond_0
    rem-int/lit16 p1, p1, 0x168

    add-int/lit16 p1, p1, 0x168

    .line 99
    :goto_0
    iget v0, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    if-ne p1, v0, :cond_1

    return-void

    .line 103
    :cond_1
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    if-eqz p2, :cond_5

    .line 105
    iget p1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mStartDegree:I

    .line 106
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationStartTime:J

    .line 108
    iget v0, p0, Lcom/android/camera/ui/RotateTextView;->mTargetDegree:I

    iget v1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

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

    .line 113
    :goto_2
    iput-boolean v1, p0, Lcom/android/camera/ui/RotateTextView;->mClockwise:Z

    .line 114
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    div-int/lit16 v0, v0, 0x10e

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/camera/ui/RotateTextView;->mAnimationEndTime:J

    goto :goto_3

    .line 116
    :cond_5
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mCurrentDegree:I

    .line 119
    :goto_3
    invoke-virtual {p0}, Landroid/widget/TextView;->invalidate()V

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/android/camera/ui/RotateTextView;->mType:I

    return-void
.end method
