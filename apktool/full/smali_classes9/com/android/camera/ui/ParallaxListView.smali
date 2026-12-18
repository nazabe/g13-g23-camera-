.class public Lcom/android/camera/ui/ParallaxListView;
.super Landroid/widget/ListView;
.source "ParallaxListView.java"


# instance fields
.field private helper:Lcom/android/camera/ui/ParallaxListViewHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/ParallaxListView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 14
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/ParallaxListView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public addParallaxedHeaderView(Landroid/view/View;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    .line 34
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListView;->helper:Lcom/android/camera/ui/ParallaxListViewHelper;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxListViewHelper;->addParallaxedHeaderView(Landroid/view/View;)V

    return-void
.end method

.method public addParallaxedHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V
    .locals 0

    .line 38
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 39
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListView;->helper:Lcom/android/camera/ui/ParallaxListViewHelper;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/ui/ParallaxListViewHelper;->addParallaxedHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    return-void
.end method

.method protected init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 23
    new-instance v0, Lcom/android/camera/ui/ParallaxListViewHelper;

    invoke-direct {v0, p1, p2, p0}, Lcom/android/camera/ui/ParallaxListViewHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/widget/ListView;)V

    iput-object v0, p0, Lcom/android/camera/ui/ParallaxListView;->helper:Lcom/android/camera/ui/ParallaxListViewHelper;

    .line 24
    invoke-super {p0, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method public setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/android/camera/ui/ParallaxListView;->helper:Lcom/android/camera/ui/ParallaxListViewHelper;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/ParallaxListViewHelper;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method
