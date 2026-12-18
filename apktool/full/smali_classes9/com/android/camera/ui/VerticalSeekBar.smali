.class public Lcom/android/camera/ui/VerticalSeekBar;
.super Landroid/widget/SeekBar;
.source "VerticalSeekBar.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_VerticalSeekBar"


# instance fields
.field private isInScrollingContainer:Z

.field private mIsDragging:Z

.field private mScaledTouchSlop:I

.field private mTouchDownY:F

.field mTouchProgressOffset:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 22
    iput-boolean p2, p0, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer:Z

    .line 43
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->mScaledTouchSlop:I

    return-void
.end method

.method private attemptClaimDrag()V
    .locals 1

    .line 218
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 221
    invoke-interface {p0, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private trackTouchEvent(Landroid/view/MotionEvent;)V
    .locals 5

    .line 164
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    .line 165
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v1

    .line 166
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingBottom()I

    move-result v2

    sub-int v3, v0, v1

    sub-int/2addr v3, v2

    .line 169
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr v0, v2

    const/4 v2, 0x0

    if-le p1, v0, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    if-ge p1, v1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    sub-int p1, v3, p1

    add-int/2addr p1, v1

    int-to-float p1, p1

    int-to-float v0, v3

    div-float v2, p1, v0

    .line 186
    iget p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->mTouchProgressOffset:F

    move v4, v2

    move v2, p1

    move p1, v4

    .line 189
    :goto_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    add-float/2addr v2, p1

    .line 191
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "progress>>>>>>>>>>>>>>>>>>>>>>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CAM_VerticalSeekBar"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    float-to-int p1, v2

    .line 195
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->setProgress(I)V

    return-void
.end method


# virtual methods
.method public isInScrollingContainer()Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer:Z

    return p0
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    monitor-enter p0

    .line 78
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 0

    monitor-enter p0

    .line 69
    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/widget/SeekBar;->onMeasure(II)V

    .line 70
    invoke-virtual {p0, p1, p2}, Landroid/widget/SeekBar;->setMeasuredDimension(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 61
    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    return-void
.end method

.method onStartTrackingTouch()V
    .locals 1

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Lcom/android/camera/ui/VerticalSeekBar;->mIsDragging:Z

    return-void
.end method

.method onStopTrackingTouch()V
    .locals 1

    const/4 v0, 0x0

    .line 213
    iput-boolean v0, p0, Lcom/android/camera/ui/VerticalSeekBar;->mIsDragging:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 84
    invoke-virtual {p0}, Landroid/widget/SeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 89
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    goto/16 :goto_2

    .line 111
    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/ui/VerticalSeekBar;->mIsDragging:Z

    if-eqz v0, :cond_2

    .line 113
    invoke-direct {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 118
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 119
    iget v3, p0, Lcom/android/camera/ui/VerticalSeekBar;->mTouchDownY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/android/camera/ui/VerticalSeekBar;->mScaledTouchSlop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_3

    .line 121
    invoke-virtual {p0, v2}, Landroid/widget/SeekBar;->setPressed(Z)V

    .line 123
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    .line 124
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->onStartTrackingTouch()V

    .line 125
    invoke-direct {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 126
    invoke-direct {p0}, Lcom/android/camera/ui/VerticalSeekBar;->attemptClaimDrag()V

    .line 130
    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/android/camera/ui/VerticalSeekBar;->onSizeChanged(IIII)V

    goto :goto_2

    .line 134
    :cond_4
    iget-boolean v0, p0, Lcom/android/camera/ui/VerticalSeekBar;->mIsDragging:Z

    if-eqz v0, :cond_5

    .line 136
    invoke-direct {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 137
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->onStopTrackingTouch()V

    .line 138
    invoke-virtual {p0, v1}, Landroid/widget/SeekBar;->setPressed(Z)V

    goto :goto_1

    .line 146
    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->onStartTrackingTouch()V

    .line 147
    invoke-direct {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 148
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->onStopTrackingTouch()V

    .line 151
    :goto_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/android/camera/ui/VerticalSeekBar;->onSizeChanged(IIII)V

    .line 155
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    goto :goto_2

    .line 92
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 95
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->mTouchDownY:F

    goto :goto_2

    .line 99
    :cond_7
    invoke-virtual {p0, v2}, Landroid/widget/SeekBar;->setPressed(Z)V

    .line 101
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    .line 102
    invoke-virtual {p0}, Lcom/android/camera/ui/VerticalSeekBar;->onStartTrackingTouch()V

    .line 103
    invoke-direct {p0, p1}, Lcom/android/camera/ui/VerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 104
    invoke-direct {p0}, Lcom/android/camera/ui/VerticalSeekBar;->attemptClaimDrag()V

    .line 106
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/android/camera/ui/VerticalSeekBar;->onSizeChanged(IIII)V

    :goto_2
    return v2
.end method

.method public setInScrollingContainer(Z)V
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/android/camera/ui/VerticalSeekBar;->isInScrollingContainer:Z

    return-void
.end method

.method public declared-synchronized setProgress(I)V
    .locals 2

    monitor-enter p0

    .line 229
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 230
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/android/camera/ui/VerticalSeekBar;->onSizeChanged(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
