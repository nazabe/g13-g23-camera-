.class public abstract Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;
.source "LoadMoreManager.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;


# instance fields
.field protected adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

.field protected isAutoLoadMore:Z

.field protected isLoadFinish:Z

.field protected loadMoreClickListener:Landroid/view/View$OnClickListener;

.field protected loadMoreView:Landroid/view/View;

.field protected onLoadMoreListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;


# direct methods
.method public static synthetic $r8$lambda$XkDno6_L8mNNDgpoJ2RxwN8keVI(Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;)V
    .locals 1

    const/4 v0, 0x1

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;Z)V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;-><init>()V

    .line 23
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreClickListener:Landroid/view/View$OnClickListener;

    .line 40
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->onLoadMoreListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;

    .line 41
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isAutoLoadMore:Z

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->onLoadMore()V

    return-void
.end method

.method private setOnLoadMoreClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreView:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getItemTypeName()Ljava/lang/String;
    .locals 0
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOnLoadMoreListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;
    .locals 0

    .line 159
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->onLoadMoreListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;

    return-object p0
.end method

.method public getViewHolderManager()Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 0
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 0
    return-object p0
.end method

.method public isAutoLoadMore()Z
    .locals 0

    .line 175
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isAutoLoadMore:Z

    return p0
.end method

.method public isClickable()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected isNeeLoadMore(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z
    .locals 1
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 80
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getFootCount()I

    move-result p0

    add-int/2addr v0, p0

    .line 81
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemPosition()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public loadCompleted(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreClickListener:Landroid/view/View$OnClickListener;

    :goto_0
    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->setOnLoadMoreClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isLoadFinish:Z

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->updateLoadCompletedView(Z)V

    return-void
.end method

.method public loadFailed()V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreClickListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->setOnLoadMoreClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->updateLoadFailedView()V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isNeeLoadMore(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isAutoLoadMore()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 65
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->onLoadMore()V

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->updateLoadInitView()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 47
    invoke-super {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;->onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    move-result-object p1

    .line 48
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreView:Landroid/view/View;

    .line 49
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadMoreClickListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->setOnLoadMoreClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method protected onLoadMore()V
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isLoadFinish:Z

    if-nez v0, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->getOnLoadMoreListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;->onLoadMore()V

    const/4 v0, 0x0

    .line 99
    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->setOnLoadMoreClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->updateLoadingMoreView()V

    :cond_0
    return-void
.end method

.method public setAdapter(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->adapter:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    return-void
.end method

.method public setAutoLoadMore(Z)V
    .locals 0

    .line 182
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->isAutoLoadMore:Z

    return-void
.end method

.method public setOnLoadMoreListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->onLoadMoreListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnLoadMoreListener;

    return-void
.end method

.method protected abstract updateLoadCompletedView(Z)V
.end method

.method protected abstract updateLoadFailedView()V
.end method

.method protected abstract updateLoadInitView()V
.end method

.method protected abstract updateLoadingMoreView()V
.end method
