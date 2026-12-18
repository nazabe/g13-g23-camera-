.class Lcom/android/camera/ui/FilterSelectorView$3;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "FilterSelectorView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilterSelectorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilterSelectorView;

.field final synthetic val$linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilterSelectorView;Landroidx/recyclerview/widget/LinearLayoutManager;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    iput-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->val$linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 3
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 113
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    if-eqz p2, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$900(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$900(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 118
    :cond_1
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilterSelectorView;->access$1000(Lcom/android/camera/ui/FilterSelectorView;I)I

    move-result p1

    .line 119
    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v0}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v0

    if-eq p1, v0, :cond_2

    .line 121
    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v1}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    sub-int/2addr p1, v0

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V

    .line 132
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p0, p2}, Lcom/android/camera/ui/FilterSelectorView;->access$902(Lcom/android/camera/ui/FilterSelectorView;I)I

    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 138
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " dx "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "rvs"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->val$linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p1

    .line 140
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->val$linearLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p2

    add-int/2addr p1, p2

    .line 141
    div-int/lit8 p1, p1, 0x2

    .line 142
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$500(Lcom/android/camera/ui/FilterSelectorView;)Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 143
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p2

    if-ne p1, p2, :cond_1

    .line 144
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p0, p3}, Lcom/android/camera/ui/FilterSelectorView;->access$502(Lcom/android/camera/ui/FilterSelectorView;Z)Z

    goto :goto_0

    .line 147
    :cond_0
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2, p1}, Lcom/android/camera/ui/FilterSelectorView;->access$302(Lcom/android/camera/ui/FilterSelectorView;I)I

    .line 148
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$600(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorAdapter;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/FilterSelectorAdapter;->setSelected(I)V

    .line 149
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$700(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p2

    add-int/lit8 p2, p2, -0x2

    invoke-interface {p1, p2}, Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;->onSelect(I)V

    .line 151
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$800(Lcom/android/camera/ui/FilterSelectorView;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$100(Lcom/android/camera/ui/FilterSelectorView;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v0}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object p2, p2, Lcom/android/camera/ui/FilterSelectorItem;->filterName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result p1

    if-nez p1, :cond_1

    .line 153
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/android/camera/ui/FilterSelectorView;->access$1000(Lcom/android/camera/ui/FilterSelectorView;I)I

    move-result p1

    .line 154
    iget-object p2, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p2}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result p2

    .line 155
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView$3;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p0}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    sub-int/2addr p1, p2

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p0, p1, p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V

    :cond_1
    :goto_0
    return-void
.end method
