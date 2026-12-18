.class public Lcom/android/camera/ui/ExposSeekBar;
.super Landroid/widget/SeekBar;
.source "ExposSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;,
        Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;
    }
.end annotation


# instance fields
.field private mDrawableChangedListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;

.field private mListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;

.field private mOldPressed:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/android/camera/ui/ExposSeekBar;->mOldPressed:Z

    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 2

    .line 75
    invoke-super {p0}, Landroid/widget/SeekBar;->drawableStateChanged()V

    .line 76
    invoke-virtual {p0}, Landroid/widget/SeekBar;->isPressed()Z

    move-result v0

    .line 77
    iget-boolean v1, p0, Lcom/android/camera/ui/ExposSeekBar;->mOldPressed:Z

    if-eq v0, v1, :cond_0

    .line 83
    iput-boolean v0, p0, Lcom/android/camera/ui/ExposSeekBar;->mOldPressed:Z

    :cond_0
    return-void
.end method

.method public isInScrollingContainer()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    monitor-enter p0

    .line 47
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :try_start_1
    iget-object p1, p0, Lcom/android/camera/ui/ExposSeekBar;->mListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;

    invoke-interface {p1}, Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;->OnSeekBarDraw()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    :catch_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/android/camera/ui/ExposSeekBar;->mDrawableChangedListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0, v1}, Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;->OnSeekBarDrawableChanged(Z)V

    .line 58
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setPressed(Z)V

    .line 67
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    goto :goto_0

    .line 60
    :cond_2
    invoke-virtual {p0, v1}, Landroid/widget/SeekBar;->setPressed(Z)V

    :goto_0
    return v0
.end method

.method public setSeekBarDrawListener(Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/android/camera/ui/ExposSeekBar;->mListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawListener;

    return-void
.end method

.method public setSeekBarDrawableChangedListener(Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/android/camera/ui/ExposSeekBar;->mDrawableChangedListener:Lcom/android/camera/ui/ExposSeekBar$OnSeekBarDrawableChangedListener;

    return-void
.end method
