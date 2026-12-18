.class public Lcom/android/camera/uvfilter/UVFilterLinearLayout;
.super Landroid/widget/LinearLayout;
.source "UVFilterLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;
    }
.end annotation


# static fields
.field public static final DIRECTION_EXPAND:I = 0x0

.field public static final DIRECTION_SHRINK:I = 0x1

.field private static final MOVE_JUDGE_DISTANCE:F = 5.0f

.field private static final TAG:Ljava/lang/String; = "UVFilterLinearLayout"


# instance fields
.field private mHasJudged:Z

.field private mIgnore:Z

.field private mLastX:F

.field private mLastY:F

.field private mOnSwipeListener:Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;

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

    .line 32
    invoke-direct {p0, p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    const/4 v1, 0x0

    .line 20
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 21
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 22
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 23
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    .line 24
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    .line 25
    iput-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    .line 26
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthLeft:I

    .line 27
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    .line 33
    iget-object v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez v1, :cond_0

    .line 35
    new-instance v1, Landroid/widget/Scroller;

    invoke-direct {v1, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 36
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 19
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 21
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 22
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 23
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    .line 24
    iput-boolean p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    .line 25
    iput-boolean p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    .line 26
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthLeft:I

    .line 27
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    .line 43
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 46
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 19
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    const/4 p3, 0x0

    .line 20
    iput p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 21
    iput p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 22
    iput p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 23
    iput p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    .line 24
    iput-boolean p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    .line 25
    iput-boolean p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    .line 26
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthLeft:I

    .line 27
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    .line 53
    iget-object p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-nez p3, :cond_0

    .line 55
    new-instance p3, Landroid/widget/Scroller;

    invoke-direct {p3, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    .line 56
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method private allowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 74
    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 75
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->allowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    return-void
.end method

.method private disAllowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 65
    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 66
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->disAllowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    return-void
.end method


# virtual methods
.method public clearPosition()V
    .locals 2

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    const/4 v1, 0x0

    .line 81
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 82
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 83
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 84
    iput v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    .line 86
    invoke-virtual {p0, v0, v0}, Landroid/widget/LinearLayout;->scrollTo(II)V

    return-void
.end method

.method public computeScroll()V
    .locals 2

    .line 213
    invoke-super {p0}, Landroid/widget/LinearLayout;->computeScroll()V

    .line 214
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->scrollTo(II)V

    .line 217
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 106
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 116
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 117
    iget-boolean v3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    if-nez v3, :cond_5

    .line 119
    iget v3, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    sub-float v3, v0, v3

    .line 120
    iget v4, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    sub-float v4, v2, v4

    mul-float v5, v3, v3

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    const/high16 v6, 0x41c80000    # 25.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_5

    .line 123
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v4, v3

    const/4 v4, 0x1

    if-lez v3, :cond_1

    .line 125
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->allowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    .line 126
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;

    if-eqz v0, :cond_3

    .line 127
    invoke-interface {v0, p0, v1}, Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;->onDirectionJudged(Lcom/android/camera/uvfilter/UVFilterLinearLayout;Z)V

    goto :goto_0

    .line 132
    :cond_1
    iget-object v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;

    if-eqz v1, :cond_2

    .line 133
    invoke-interface {v1, p0, v4}, Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;->onDirectionJudged(Lcom/android/camera/uvfilter/UVFilterLinearLayout;Z)V

    .line 135
    :cond_2
    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 136
    iput v2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 138
    :cond_3
    :goto_0
    iput-boolean v4, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    .line 139
    iput-boolean v4, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    goto :goto_1

    .line 109
    :cond_4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->disAllowParentsInterceptTouchEvent(Landroid/view/ViewParent;)V

    .line 110
    iput-boolean v1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    .line 111
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 112
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    .line 146
    :cond_5
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 154
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 91
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    const/4 p1, 0x0

    .line 93
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 94
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthLeft:I

    mul-int/lit8 p2, p2, 0x5

    .line 95
    iput p2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    .line 97
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    const/4 p1, 0x0

    .line 98
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 99
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 100
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartX:F

    .line 101
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartY:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 159
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_5

    goto :goto_0

    .line 169
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 171
    iput-boolean v2, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mIgnore:Z

    goto :goto_0

    .line 175
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 176
    iget v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    sub-float v0, p1, v0

    .line 177
    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 178
    iget-boolean p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mHasJudged:Z

    if-eqz p1, :cond_6

    .line 180
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    neg-float v0, v0

    float-to-int v0, v0

    add-int/2addr p1, v0

    .line 181
    iget v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    if-le p1, v0, :cond_2

    .line 182
    invoke-virtual {p0, v0, v2}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    :cond_2
    if-gez p1, :cond_3

    .line 184
    invoke-virtual {p0, v2, v2}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 186
    :cond_3
    invoke-virtual {p0, p1, v2}, Landroid/widget/LinearLayout;->scrollTo(II)V

    goto :goto_0

    .line 192
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    goto :goto_0

    .line 163
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastX:F

    .line 164
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mLastY:F

    .line 165
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result p1

    iput p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mStartScrollX:I

    :cond_6
    :goto_0
    return v1
.end method

.method public scrollAuto(I)V
    .locals 6

    .line 202
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getScrollX()I

    move-result v1

    if-nez p1, :cond_0

    .line 204
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    iget p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mWidthRight:I

    sub-int v3, p1, v1

    const/4 v4, 0x0

    const/16 v5, 0x12c

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    neg-int v3, v1

    const/4 v4, 0x0

    const/16 v5, 0x12c

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 208
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method public setOnSwipeListener(Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/android/camera/uvfilter/UVFilterLinearLayout;->mOnSwipeListener:Lcom/android/camera/uvfilter/UVFilterLinearLayout$OnSwipeListener;

    return-void
.end method
