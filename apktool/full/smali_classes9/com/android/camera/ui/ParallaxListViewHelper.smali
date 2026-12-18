.class public Lcom/android/camera/ui/ParallaxListViewHelper;
.super Ljava/lang/Object;
.source "ParallaxListViewHelper.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;
    }
.end annotation


# static fields
.field private static final DEFAULT_ALPHA_FACTOR:F = -1.0f

.field private static final DEFAULT_IS_CIRCULAR:Z = false

.field private static final DEFAULT_PARALLAX_FACTOR:F = 1.9f


# instance fields
.field private alphaFactor:F

.field private isCircular:Z

.field private listView:Landroid/widget/ListView;

.field private listener:Landroid/widget/AbsListView$OnScrollListener;

.field private parallaxFactor:F

.field private parallaxedView:Lcom/android/camera/ui/ParallaxedView;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/widget/ListView;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3ff33333    # 1.9f

    .line 17
    iput v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxFactor:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 18
    iput v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->alphaFactor:F

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listener:Landroid/widget/AbsListView$OnScrollListener;

    .line 25
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/ui/ParallaxListViewHelper;->init(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/widget/ListView;)V

    return-void
.end method

.method private circularParallax()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    neg-int v0, v0

    if-ltz v0, :cond_0

    .line 63
    invoke-direct {p0}, Lcom/android/camera/ui/ParallaxListViewHelper;->fillParallaxedViews()V

    .line 64
    invoke-direct {p0, v0}, Lcom/android/camera/ui/ParallaxListViewHelper;->setFilters(I)V

    :cond_0
    return-void
.end method

.method private fillParallaxedViews()V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/ParallaxedView;->is(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    if-eqz v0, :cond_1

    .line 92
    invoke-direct {p0}, Lcom/android/camera/ui/ParallaxListViewHelper;->resetFilters()V

    .line 93
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    invoke-virtual {p0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/camera/ui/ParallaxedView;->setView(Landroid/view/View;)V

    goto :goto_0

    .line 95
    :cond_1
    new-instance v0, Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;

    iget-object v2, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;-><init>(Lcom/android/camera/ui/ParallaxListViewHelper;Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    :cond_2
    :goto_0
    return-void
.end method

.method private headerParallax()V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    neg-int v0, v0

    if-ltz v0, :cond_0

    .line 74
    invoke-direct {p0, v0}, Lcom/android/camera/ui/ParallaxListViewHelper;->setFilters(I)V

    :cond_0
    return-void
.end method

.method private resetFilters()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ParallaxedView;->setOffset(F)V

    .line 102
    iget v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->alphaFactor:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ParallaxedView;->setAlpha(F)V

    .line 104
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    invoke-virtual {p0}, Lcom/android/camera/ui/ParallaxedView;->animateNow()V

    return-void
.end method

.method private setFilters(I)V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    int-to-float v1, p1

    iget v2, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxFactor:F

    div-float v2, v1, v2

    invoke-virtual {v0, v2}, Lcom/android/camera/ui/ParallaxedView;->setOffset(F)V

    .line 82
    iget v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->alphaFactor:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_1

    if-gtz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x42c80000    # 100.0f

    mul-float/2addr v1, v0

    div-float/2addr p1, v1

    .line 84
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/ParallaxedView;->setAlpha(F)V

    .line 86
    :cond_1
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    invoke-virtual {p0}, Lcom/android/camera/ui/ParallaxedView;->animateNow()V

    return-void
.end method


# virtual methods
.method protected addParallaxedHeaderView(Landroid/view/View;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxListViewHelper;->addParallaxedView(Landroid/view/View;)V

    return-void
.end method

.method protected addParallaxedHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxListViewHelper;->addParallaxedView(Landroid/view/View;)V

    return-void
.end method

.method protected addParallaxedView(Landroid/view/View;)V
    .locals 1

    .line 49
    new-instance v0, Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/ui/ParallaxListViewHelper$ListViewParallaxedItem;-><init>(Lcom/android/camera/ui/ParallaxListViewHelper;Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxedView:Lcom/android/camera/ui/ParallaxedView;

    return-void
.end method

.method protected init(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/widget/ListView;)V
    .locals 0

    .line 29
    iput-object p3, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listView:Landroid/widget/ListView;

    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/android/camera/ui/ParallaxListViewHelper;->parallaxScroll()V

    .line 110
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz p0, :cond_0

    .line 111
    invoke-interface {p0, p1, p2, p3, p4}, Landroid/widget/AbsListView$OnScrollListener;->onScroll(Landroid/widget/AbsListView;III)V

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz p0, :cond_0

    .line 117
    invoke-interface {p0, p1, p2}, Landroid/widget/AbsListView$OnScrollListener;->onScrollStateChanged(Landroid/widget/AbsListView;I)V

    :cond_0
    return-void
.end method

.method protected parallaxScroll()V
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->isCircular:Z

    if-eqz v0, :cond_0

    .line 54
    invoke-direct {p0}, Lcom/android/camera/ui/ParallaxListViewHelper;->circularParallax()V

    goto :goto_0

    .line 56
    :cond_0
    invoke-direct {p0}, Lcom/android/camera/ui/ParallaxListViewHelper;->headerParallax()V

    :goto_0
    return-void
.end method

.method protected setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/android/camera/ui/ParallaxListViewHelper;->listener:Landroid/widget/AbsListView$OnScrollListener;

    return-void
.end method
