.class public abstract Lcom/android/camera/ui/ParallaxedView;
.super Ljava/lang/Object;
.source "ParallaxedView.java"


# static fields
.field private static isAPI11:Z

.field private static isAPI18:Z


# instance fields
.field protected animations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/animation/Animation;",
            ">;"
        }
    .end annotation
.end field

.field protected clippingRect:Landroid/graphics/Rect;

.field protected firstRectGet:Z

.field protected lastOffset:I

.field private lastScrollY:I

.field protected view:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    .line 16
    sput-boolean v0, Lcom/android/camera/ui/ParallaxedView;->isAPI11:Z

    .line 17
    sput-boolean v0, Lcom/android/camera/ui/ParallaxedView;->isAPI18:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/android/camera/ui/ParallaxedView;->firstRectGet:Z

    .line 28
    iput v0, p0, Lcom/android/camera/ui/ParallaxedView;->lastOffset:I

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->animations:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method protected declared-synchronized addAnimation(Landroid/view/animation/Animation;)V
    .locals 1

    monitor-enter p0

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->animations:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected alphaPreICS(Landroid/view/View;F)V
    .locals 0

    .line 95
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, p2, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxedView;->addAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method protected declared-synchronized animateNow()V
    .locals 5

    monitor-enter p0

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_2

    .line 101
    new-instance v1, Landroid/view/animation/AnimationSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 102
    iget-object v3, p0, Lcom/android/camera/ui/ParallaxedView;->animations:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/animation/Animation;

    if-eqz v4, :cond_0

    .line 104
    invoke-virtual {v1, v4}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    :cond_1
    const-wide/16 v3, 0x0

    .line 105
    invoke-virtual {v1, v3, v4}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    .line 106
    invoke-virtual {v1, v2}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    .line 107
    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 108
    invoke-virtual {v1}, Landroid/view/animation/AnimationSet;->start()V

    .line 109
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->animations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public is(Landroid/view/View;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 34
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setAlpha(F)V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 83
    sget-boolean v1, Lcom/android/camera/ui/ParallaxedView;->isAPI11:Z

    if-eqz v1, :cond_0

    .line 84
    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/ParallaxedView;->alphaPreICS(Landroid/view/View;F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOffset(F)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 41
    sget-boolean v1, Lcom/android/camera/ui/ParallaxedView;->isAPI11:Z

    if-eqz v1, :cond_0

    .line 42
    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    .line 44
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/ParallaxedView;->translatePreICS(Landroid/view/View;F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOffset(FI)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_5

    .line 52
    sget-boolean v1, Lcom/android/camera/ui/ParallaxedView;->isAPI11:Z

    if-eqz v1, :cond_4

    .line 53
    iget-boolean v1, p0, Lcom/android/camera/ui/ParallaxedView;->firstRectGet:Z

    if-nez v1, :cond_0

    .line 54
    iget-object v1, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 55
    iget-object v1, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 56
    iget-object v1, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 57
    iget-object v1, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x1

    .line 58
    iput-boolean v1, p0, Lcom/android/camera/ui/ParallaxedView;->firstRectGet:Z

    .line 60
    :cond_0
    iget v1, p0, Lcom/android/camera/ui/ParallaxedView;->lastScrollY:I

    if-nez v1, :cond_1

    .line 61
    iput p2, p0, Lcom/android/camera/ui/ParallaxedView;->lastScrollY:I

    .line 63
    :cond_1
    iget v1, p0, Lcom/android/camera/ui/ParallaxedView;->lastScrollY:I

    sub-int/2addr v1, p2

    .line 64
    iget-object v2, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v1

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 65
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 66
    sget-boolean p1, Lcom/android/camera/ui/ParallaxedView;->isAPI18:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 67
    :cond_2
    iput p2, p0, Lcom/android/camera/ui/ParallaxedView;->lastScrollY:I

    .line 68
    sget-boolean p1, Lcom/android/camera/ui/ParallaxedView;->isAPI18:Z

    if-eqz p1, :cond_5

    .line 69
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxedView;->clippingRect:Landroid/graphics/Rect;

    iget p1, p0, Landroid/graphics/Rect;->bottom:I

    iget p0, p0, Landroid/graphics/Rect;->top:I

    if-gt p1, p0, :cond_3

    const/4 p0, 0x4

    .line 70
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    .line 72
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 76
    :cond_4
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/ParallaxedView;->translatePreICS(Landroid/view/View;F)V

    :cond_5
    :goto_0
    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    .line 114
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxedView;->view:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method protected abstract translatePreICS(Landroid/view/View;F)V
.end method
