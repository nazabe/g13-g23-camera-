.class public Lcom/android/camera/ui/FilterLinearLayout;
.super Landroid/widget/LinearLayout;
.source "FilterLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;
    }
.end annotation


# static fields
.field public static final DIRECTION_EXPAND:I = 0x0

.field public static final DIRECTION_SHRINK:I = 0x1

.field private static final MOVE_JUDGE_DISTANCE:F = 5.0f

.field private static final TAG:Ljava/lang/String; = "FilterLinearLayout"


# instance fields
.field private mAdjWidthRight:I

.field private mHasJudged:Z

.field private mIgnore:Z

.field private mLastX:F

.field private mLastY:F

.field private mOnSwipeListener:Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;

.field private mScroller:Landroid/widget/Scroller;

.field private mStartScrollX:I

.field private mStartX:F

.field private mStartY:F

.field private mWidthLeft:I

.field private mWidthRight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    .line 26
    iput-boolean v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    .line 28
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthLeft:I

    .line 29
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    .line 30
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mAdjWidthRight:I

    .line 36
    iget-object v1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Landroid/widget/Scroller;

    invoke-direct {v1, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 38
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 25
    iput-boolean p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    .line 26
    iput-boolean p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    .line 28
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthLeft:I

    .line 29
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    .line 30
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mAdjWidthRight:I

    .line 44
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 46
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 25
    iput-boolean p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    .line 26
    iput-boolean p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    .line 28
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthLeft:I

    .line 29
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    .line 30
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mAdjWidthRight:I

    .line 52
    iget-object p3, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez p3, :cond_0

    .line 53
    new-instance p3, Landroid/widget/Scroller;

    invoke-direct {p3, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 54
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method private allowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 71
    invoke-interface {p1, p0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method private disAllowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    .line 63
    invoke-interface {p1, p0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method


# virtual methods
.method public clearPosition()V
    .locals 1

    const/4 v0, 0x0

    .line 217
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastX:F

    .line 218
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastY:F

    .line 219
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartX:F

    .line 220
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartY:F

    const/4 v0, 0x0

    .line 221
    invoke-virtual {p0, v0, v0}, Landroid/widget/LinearLayout;->scrollTo(II)V

    return-void
.end method

.method public computeScroll()V
    .locals 2

    .line 209
    invoke-super {p0}, Landroid/widget/LinearLayout;->computeScroll()V

    .line 210
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    .line 212
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 86
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 94
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 95
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 96
    iget-boolean v3, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    if-eqz v3, :cond_1

    goto :goto_1

    .line 99
    :cond_1
    iget v3, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartX:F

    sub-float v3, v0, v3

    .line 100
    iget v4, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartY:F

    sub-float v4, v2, v4

    mul-float v5, v3, v3

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    const/high16 v6, 0x43c80000    # 400.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_6

    .line 102
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v4, v3

    const/4 v4, 0x1

    if-lez v3, :cond_2

    .line 103
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilterLinearLayout;->allowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    .line 104
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;

    if-eqz v0, :cond_4

    .line 105
    invoke-interface {v0, p0, v1}, Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;->onDirectionJudged(Lcom/android/camera/ui/FilterLinearLayout;Z)V

    goto :goto_0

    .line 108
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;

    if-eqz v1, :cond_3

    .line 109
    invoke-interface {v1, p0, v4}, Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;->onDirectionJudged(Lcom/android/camera/ui/FilterLinearLayout;Z)V

    .line 111
    :cond_3
    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastX:F

    .line 112
    iput v2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastY:F

    .line 114
    :cond_4
    :goto_0
    iput-boolean v4, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    .line 115
    iput-boolean v4, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    goto :goto_1

    .line 88
    :cond_5
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/ui/FilterLinearLayout;->disAllowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    .line 89
    iput-boolean v1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    .line 90
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartX:F

    .line 91
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartY:F

    .line 124
    :cond_6
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 133
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 76
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    const/4 p1, 0x0

    .line 78
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x3c

    .line 79
    iput p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mAdjWidthRight:I

    .line 80
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthLeft:I

    mul-int/lit8 p1, p1, 0x5

    .line 81
    iget p2, p0, Lcom/android/camera/ui/FilterLinearLayout;->mAdjWidthRight:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 138
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_8

    goto :goto_0

    .line 150
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    if-eqz v0, :cond_1

    .line 151
    iput-boolean v1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mIgnore:Z

    goto :goto_0

    .line 153
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 154
    iget v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastX:F

    sub-float v0, p1, v0

    .line 155
    iput p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastX:F

    .line 156
    iget-boolean p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mHasJudged:Z

    if-nez p1, :cond_2

    goto :goto_0

    .line 159
    :cond_2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    neg-float v0, v0

    float-to-int v0, v0

    add-int/2addr p1, v0

    .line 162
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_5

    if-lez p1, :cond_3

    .line 164
    invoke-virtual {p0, v1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 166
    :cond_3
    iget v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    neg-int v2, v0

    if-ge p1, v2, :cond_4

    neg-int p1, v0

    .line 167
    invoke-virtual {p0, p1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 170
    :cond_4
    invoke-virtual {p0, p1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 173
    :cond_5
    iget v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    if-le p1, v0, :cond_6

    .line 174
    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    :cond_6
    if-gez p1, :cond_7

    .line 177
    invoke-virtual {p0, v1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 180
    :cond_7
    invoke-virtual {p0, p1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 141
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastX:F

    .line 142
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mLastY:F

    .line 143
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mStartScrollX:I

    .line 146
    invoke-virtual {p0, p1, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    :goto_0
    return v1
.end method

.method public scrollAuto(I)V
    .locals 6

    .line 196
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v1

    if-nez p1, :cond_0

    .line 198
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    iget p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mWidthRight:I

    sub-int v3, p1, v1

    const/4 v4, 0x0

    const/16 v5, 0x12c

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/FilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    neg-int v3, v1

    const/4 v4, 0x0

    const/16 v5, 0x12c

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 204
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setOnSwipeListener(Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/android/camera/ui/FilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/ui/FilterLinearLayout$OnSwipeListener;

    return-void
.end method
