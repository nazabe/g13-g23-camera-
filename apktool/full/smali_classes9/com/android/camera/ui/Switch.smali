.class public Lcom/android/camera/ui/Switch;
.super Landroid/widget/CompoundButton;
.source "Switch.java"


# static fields
.field private static final CHECKED_STATE_SET:[I

.field private static final TOUCH_MODE_DOWN:I = 0x1

.field private static final TOUCH_MODE_DRAGGING:I = 0x2

.field private static final TOUCH_MODE_IDLE:I


# instance fields
.field private mMinFlingVelocity:I

.field private mOffLayout:Landroid/text/Layout;

.field private mOnLayout:Landroid/text/Layout;

.field private mSwitchBottom:I

.field private mSwitchHeight:I

.field private mSwitchLeft:I

.field private mSwitchMinWidth:I

.field private mSwitchPadding:I

.field private mSwitchRight:I

.field private mSwitchTextMaxWidth:I

.field private mSwitchTop:I

.field private mSwitchWidth:I

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTextColors:Landroid/content/res/ColorStateList;

.field private mTextOff:Ljava/lang/CharSequence;

.field private mTextOn:Ljava/lang/CharSequence;

.field private mTextPaint:Landroid/text/TextPaint;

.field private mThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private mThumbPosition:F

.field private mThumbTextPadding:I

.field private mThumbWidth:I

.field private mTouchMode:I

.field private mTouchSlop:I

.field private mTouchX:F

.field private mTouchY:F

.field private mTrackDrawable:Landroid/graphics/drawable/Drawable;

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100a0

    .line 87
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/camera/ui/Switch;->CHECKED_STATE_SET:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f040460

    .line 99
    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/ui/Switch;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 112
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/CompoundButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 67
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/Switch;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 85
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    .line 114
    new-instance p2, Landroid/text/TextPaint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    .line 115
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 116
    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    .line 117
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    iput p3, v0, Landroid/text/TextPaint;->density:F

    const p3, 0x7f080554

    .line 118
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    const p3, 0x7f080559

    .line 119
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    const p3, 0x7f12010b

    .line 120
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/Switch;->mTextOn:Ljava/lang/CharSequence;

    const p3, 0x7f12010a

    .line 121
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/camera/ui/Switch;->mTextOff:Ljava/lang/CharSequence;

    const p3, 0x7f07048a

    .line 122
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/Switch;->mThumbTextPadding:I

    const p3, 0x7f070470

    .line 123
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/Switch;->mSwitchMinWidth:I

    const p3, 0x7f070472

    .line 124
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/android/camera/ui/Switch;->mSwitchTextMaxWidth:I

    const p3, 0x7f070471

    .line 125
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/Switch;->mSwitchPadding:I

    const p2, 0x1030101

    .line 126
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/Switch;->setSwitchTextAppearance(Landroid/content/Context;I)V

    .line 128
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 129
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/android/camera/ui/Switch;->mTouchSlop:I

    .line 130
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/Switch;->mMinFlingVelocity:I

    .line 133
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->refreshDrawableState()V

    .line 134
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/Switch;->setChecked(Z)V

    return-void
.end method

.method private animateThumbToCheckedState(Z)V
    .locals 0

    .line 316
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/Switch;->setChecked(Z)V

    return-void
.end method

.method private cancelSuperTouch(Landroid/view/MotionEvent;)V
    .locals 1

    .line 282
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    const/4 v0, 0x3

    .line 283
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    .line 284
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 285
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method private getTargetCheckedState()Z
    .locals 1

    .line 320
    iget v0, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    invoke-direct {p0}, Lcom/android/camera/ui/Switch;->getThumbScrollRange()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    int-to-float p0, p0

    cmpl-float p0, v0, p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private getThumbScrollRange()I
    .locals 2

    .line 429
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 432
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 433
    iget v0, p0, Lcom/android/camera/ui/Switch;->mSwitchWidth:I

    iget v1, p0, Lcom/android/camera/ui/Switch;->mThumbWidth:I

    sub-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    iget v1, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    iget p0, p0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, p0

    return v0
.end method

.method private hitThumb(FF)Z
    .locals 6

    .line 205
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 206
    iget v0, p0, Lcom/android/camera/ui/Switch;->mSwitchTop:I

    iget v1, p0, Lcom/android/camera/ui/Switch;->mTouchSlop:I

    sub-int/2addr v0, v1

    .line 207
    iget v2, p0, Lcom/android/camera/ui/Switch;->mSwitchLeft:I

    iget v3, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    add-int/2addr v2, v3

    sub-int/2addr v2, v1

    .line 208
    iget v3, p0, Lcom/android/camera/ui/Switch;->mThumbWidth:I

    add-int/2addr v3, v2

    iget-object v4, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v5

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v4

    add-int/2addr v3, v1

    .line 210
    iget p0, p0, Lcom/android/camera/ui/Switch;->mSwitchBottom:I

    add-int/2addr p0, v1

    int-to-float v1, v2

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    int-to-float v1, v3

    cmpg-float p1, p1, v1

    if-gez p1, :cond_0

    int-to-float p1, v0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_0

    int-to-float p0, p0

    cmpg-float p0, p2, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private makeLayout(Ljava/lang/CharSequence;I)Landroid/text/Layout;
    .locals 14

    move-object v0, p0

    .line 192
    iget-object v1, v0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    move-object v3, p1

    invoke-static {p1, v1}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v7, v1

    .line 193
    new-instance v1, Landroid/text/StaticLayout;

    const/4 v4, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    iget-object v6, v0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    sget-object v8, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v11, 0x1

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    move/from16 v0, p2

    .line 197
    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v13

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZLandroid/text/TextUtils$TruncateAt;I)V

    return-object v1
.end method

.method private setThumbPosition(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 324
    invoke-direct {p0}, Lcom/android/camera/ui/Switch;->getThumbScrollRange()I

    move-result p1

    int-to-float p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    return-void
.end method

.method private stopDrag(Landroid/view/MotionEvent;)V
    .locals 4

    const/4 v0, 0x0

    .line 294
    iput v0, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    .line 296
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v0

    .line 298
    :goto_0
    invoke-direct {p0, p1}, Lcom/android/camera/ui/Switch;->cancelSuperTouch(Landroid/view/MotionEvent;)V

    if-eqz v1, :cond_3

    .line 302
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {p1, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 303
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p1

    .line 304
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/android/camera/ui/Switch;->mMinFlingVelocity:I

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    move v0, v2

    goto :goto_1

    .line 307
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/ui/Switch;->getTargetCheckedState()Z

    move-result v0

    .line 309
    :cond_2
    :goto_1
    invoke-direct {p0, v0}, Lcom/android/camera/ui/Switch;->animateThumbToCheckedState(Z)V

    goto :goto_2

    .line 311
    :cond_3
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/camera/ui/Switch;->animateThumbToCheckedState(Z)V

    :goto_2
    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 2

    .line 448
    invoke-super {p0}, Landroid/widget/CompoundButton;->drawableStateChanged()V

    .line 450
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getDrawableState()[I

    move-result-object v0

    .line 454
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 455
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 457
    :cond_1
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->invalidate()V

    return-void
.end method

.method public getCompoundPaddingRight()I
    .locals 2

    .line 421
    invoke-super {p0}, Landroid/widget/CompoundButton;->getCompoundPaddingRight()I

    move-result v0

    iget v1, p0, Lcom/android/camera/ui/Switch;->mSwitchWidth:I

    add-int/2addr v0, v1

    .line 422
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 423
    iget p0, p0, Lcom/android/camera/ui/Switch;->mSwitchPadding:I

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 1

    .line 467
    invoke-super {p0}, Landroid/widget/CompoundButton;->jumpDrawablesToCurrentState()V

    .line 468
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    .line 469
    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    return-void
.end method

.method protected onCreateDrawableState(I)[I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 438
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 440
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 441
    sget-object p0, Lcom/android/camera/ui/Switch;->CHECKED_STATE_SET:[I

    invoke-static {p1, p0}, Landroid/widget/CompoundButton;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 375
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onDraw(Landroid/graphics/Canvas;)V

    .line 378
    iget v0, p0, Lcom/android/camera/ui/Switch;->mSwitchLeft:I

    .line 379
    iget v1, p0, Lcom/android/camera/ui/Switch;->mSwitchTop:I

    .line 380
    iget v2, p0, Lcom/android/camera/ui/Switch;->mSwitchRight:I

    .line 381
    iget v3, p0, Lcom/android/camera/ui/Switch;->mSwitchBottom:I

    .line 383
    iget-object v4, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 384
    iget-object v4, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 386
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 388
    iget-object v4, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v5, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 389
    iget-object v4, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v5

    .line 390
    iget v5, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v1

    .line 391
    iget v6, v4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v6

    .line 392
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v4, v3, v4

    .line 393
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 395
    iget-object v2, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v6, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 396
    iget v2, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v2, v6

    float-to-int v2, v2

    .line 397
    iget-object v6, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    iget v7, v6, Landroid/graphics/Rect;->left:I

    sub-int v7, v0, v7

    add-int/2addr v7, v2

    add-int/2addr v0, v2

    .line 398
    iget v2, p0, Lcom/android/camera/ui/Switch;->mThumbWidth:I

    add-int/2addr v0, v2

    iget v2, v6, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v2

    .line 400
    iget-object v2, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v7, v1, v0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 401
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 404
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTextColors:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_0

    .line 405
    iget-object v2, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getDrawableState()[I

    move-result-object v3

    iget-object v6, p0, Lcom/android/camera/ui/Switch;->mTextColors:Landroid/content/res/ColorStateList;

    .line 406
    invoke-virtual {v6}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v6

    .line 405
    invoke-virtual {v1, v3, v6}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 408
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getDrawableState()[I

    move-result-object v2

    iput-object v2, v1, Landroid/text/TextPaint;->drawableState:[I

    .line 410
    invoke-direct {p0}, Lcom/android/camera/ui/Switch;->getTargetCheckedState()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mOnLayout:Landroid/text/Layout;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mOffLayout:Landroid/text/Layout;

    :goto_0
    add-int/2addr v7, v0

    .line 412
    div-int/lit8 v7, v7, 0x2

    invoke-virtual {p0}, Landroid/text/Layout;->getEllipsizedWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v7, v0

    int-to-float v0, v7

    add-int/2addr v5, v4

    div-int/lit8 v5, v5, 0x2

    .line 413
    invoke-virtual {p0}, Landroid/text/Layout;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v5, v1

    int-to-float v1, v5

    .line 412
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 414
    invoke-virtual {p0, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    .line 416
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    .line 474
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 475
    const-class p0, Lcom/android/camera/ui/Switch;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .line 480
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 481
    const-class v0, Lcom/android/camera/ui/Switch;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 482
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mTextOn:Ljava/lang/CharSequence;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mTextOff:Ljava/lang/CharSequence;

    .line 483
    :goto_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 484
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 485
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 486
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 488
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 489
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 490
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 336
    invoke-super/range {p0 .. p5}, Landroid/widget/CompoundButton;->onLayout(ZIIII)V

    .line 338
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/camera/ui/Switch;->setThumbPosition(Z)V

    .line 343
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getPaddingRight()I

    move-result p2

    sub-int/2addr p1, p2

    .line 344
    iget p2, p0, Lcom/android/camera/ui/Switch;->mSwitchWidth:I

    sub-int p2, p1, p2

    .line 348
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getGravity()I

    move-result p3

    and-int/lit8 p3, p3, 0x70

    const/16 p4, 0x10

    if-eq p3, p4, :cond_1

    const/16 p4, 0x50

    if-eq p3, p4, :cond_0

    .line 351
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getPaddingTop()I

    move-result p3

    .line 352
    iget p4, p0, Lcom/android/camera/ui/Switch;->mSwitchHeight:I

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getHeight()I

    move-result p3

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getPaddingBottom()I

    move-result p4

    sub-int p4, p3, p4

    .line 363
    iget p3, p0, Lcom/android/camera/ui/Switch;->mSwitchHeight:I

    sub-int p3, p4, p3

    goto :goto_1

    .line 356
    :cond_1
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getPaddingTop()I

    move-result p3

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getHeight()I

    move-result p4

    add-int/2addr p3, p4

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getPaddingBottom()I

    move-result p4

    sub-int/2addr p3, p4

    div-int/lit8 p3, p3, 0x2

    iget p4, p0, Lcom/android/camera/ui/Switch;->mSwitchHeight:I

    div-int/lit8 p5, p4, 0x2

    sub-int/2addr p3, p5

    :goto_0
    add-int/2addr p4, p3

    .line 367
    :goto_1
    iput p2, p0, Lcom/android/camera/ui/Switch;->mSwitchLeft:I

    .line 368
    iput p3, p0, Lcom/android/camera/ui/Switch;->mSwitchTop:I

    .line 369
    iput p4, p0, Lcom/android/camera/ui/Switch;->mSwitchBottom:I

    .line 370
    iput p1, p0, Lcom/android/camera/ui/Switch;->mSwitchRight:I

    return-void
.end method

.method public onMeasure(II)V
    .locals 3

    .line 153
    invoke-super {p0, p1, p2}, Landroid/widget/CompoundButton;->onMeasure(II)V

    .line 154
    invoke-virtual {p0, p1, p2}, Landroid/widget/CompoundButton;->setMeasuredDimension(II)V

    .line 155
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mOnLayout:Landroid/text/Layout;

    if-nez p1, :cond_0

    .line 156
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mTextOn:Ljava/lang/CharSequence;

    iget p2, p0, Lcom/android/camera/ui/Switch;->mSwitchTextMaxWidth:I

    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/Switch;->makeLayout(Ljava/lang/CharSequence;I)Landroid/text/Layout;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/Switch;->mOnLayout:Landroid/text/Layout;

    .line 158
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mOffLayout:Landroid/text/Layout;

    if-nez p1, :cond_1

    .line 159
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mTextOff:Ljava/lang/CharSequence;

    iget p2, p0, Lcom/android/camera/ui/Switch;->mSwitchTextMaxWidth:I

    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/Switch;->makeLayout(Ljava/lang/CharSequence;I)Landroid/text/Layout;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/Switch;->mOffLayout:Landroid/text/Layout;

    .line 162
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 163
    iget p1, p0, Lcom/android/camera/ui/Switch;->mSwitchTextMaxWidth:I

    iget-object p2, p0, Lcom/android/camera/ui/Switch;->mOnLayout:Landroid/text/Layout;

    .line 164
    invoke-virtual {p2}, Landroid/text/Layout;->getWidth()I

    move-result p2

    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mOffLayout:Landroid/text/Layout;

    invoke-virtual {v0}, Landroid/text/Layout;->getWidth()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 163
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 165
    iget p2, p0, Lcom/android/camera/ui/Switch;->mSwitchMinWidth:I

    mul-int/lit8 v0, p1, 0x2

    iget v1, p0, Lcom/android/camera/ui/Switch;->mThumbTextPadding:I

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/camera/ui/Switch;->mTempRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v2

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 167
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    .line 169
    iget v1, p0, Lcom/android/camera/ui/Switch;->mThumbTextPadding:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/ui/Switch;->mThumbWidth:I

    .line 171
    iput p2, p0, Lcom/android/camera/ui/Switch;->mSwitchWidth:I

    .line 172
    iput v0, p0, Lcom/android/camera/ui/Switch;->mSwitchHeight:I

    .line 174
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getMeasuredHeight()I

    move-result p1

    .line 175
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getMeasuredWidth()I

    move-result p2

    if-ge p1, v0, :cond_2

    .line 177
    invoke-virtual {p0, p2, v0}, Landroid/widget/CompoundButton;->setMeasuredDimension(II)V

    :cond_2
    return-void
.end method

.method public onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0xe
    .end annotation

    .line 184
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 185
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mOnLayout:Landroid/text/Layout;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mOffLayout:Landroid/text/Layout;

    :goto_0
    invoke-virtual {p0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    .line 186
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 187
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 216
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 217
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    const/4 v2, 0x2

    if-eq v0, v1, :cond_5

    if-eq v0, v2, :cond_0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_5

    goto/16 :goto_0

    .line 231
    :cond_0
    iget v0, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    if-eq v0, v1, :cond_3

    if-eq v0, v2, :cond_1

    goto/16 :goto_0

    .line 251
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 252
    iget v0, p0, Lcom/android/camera/ui/Switch;->mTouchX:F

    sub-float v0, p1, v0

    .line 253
    iget v2, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    add-float/2addr v2, v0

    .line 254
    invoke-direct {p0}, Lcom/android/camera/ui/Switch;->getThumbScrollRange()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    .line 253
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 255
    iget v2, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_2

    .line 256
    iput v0, p0, Lcom/android/camera/ui/Switch;->mThumbPosition:F

    .line 257
    iput p1, p0, Lcom/android/camera/ui/Switch;->mTouchX:F

    .line 258
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->invalidate()V

    :cond_2
    return v1

    .line 237
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    .line 239
    iget v4, p0, Lcom/android/camera/ui/Switch;->mTouchX:F

    sub-float v4, v0, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/android/camera/ui/Switch;->mTouchSlop:I

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_4

    iget v4, p0, Lcom/android/camera/ui/Switch;->mTouchY:F

    sub-float v4, v3, v4

    .line 240
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/android/camera/ui/Switch;->mTouchSlop:I

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_8

    .line 241
    :cond_4
    iput v2, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    .line 242
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 243
    iput v0, p0, Lcom/android/camera/ui/Switch;->mTouchX:F

    .line 244
    iput v3, p0, Lcom/android/camera/ui/Switch;->mTouchY:F

    return v1

    .line 268
    :cond_5
    iget v0, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    if-ne v0, v2, :cond_6

    .line 269
    invoke-direct {p0, p1}, Lcom/android/camera/ui/Switch;->stopDrag(Landroid/view/MotionEvent;)V

    return v1

    :cond_6
    const/4 v0, 0x0

    .line 272
    iput v0, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    .line 273
    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    goto :goto_0

    .line 220
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 221
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 222
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-direct {p0, v0, v2}, Lcom/android/camera/ui/Switch;->hitThumb(FF)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 223
    iput v1, p0, Lcom/android/camera/ui/Switch;->mTouchMode:I

    .line 224
    iput v0, p0, Lcom/android/camera/ui/Switch;->mTouchX:F

    .line 225
    iput v2, p0, Lcom/android/camera/ui/Switch;->mTouchY:F

    .line 278
    :cond_8
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setChecked(Z)V
    .locals 0

    .line 329
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 330
    invoke-direct {p0, p1}, Lcom/android/camera/ui/Switch;->setThumbPosition(Z)V

    .line 331
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->invalidate()V

    return-void
.end method

.method public setSwitchTextAppearance(Landroid/content/Context;I)V
    .locals 0

    .line 142
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 143
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p2

    iput-object p2, p0, Lcom/android/camera/ui/Switch;->mTextColors:Landroid/content/res/ColorStateList;

    const p2, 0x7f07048b

    .line 144
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 145
    iget-object p2, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/text/TextPaint;->getTextSize()F

    move-result p2

    cmpl-float p2, p1, p2

    if-eqz p2, :cond_0

    .line 146
    iget-object p2, p0, Lcom/android/camera/ui/Switch;->mTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 147
    invoke-virtual {p0}, Landroid/widget/CompoundButton;->requestLayout()V

    :cond_0
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 462
    invoke-super {p0, p1}, Landroid/widget/CompoundButton;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ui/Switch;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/ui/Switch;->mTrackDrawable:Landroid/graphics/drawable/Drawable;

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
