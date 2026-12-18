.class public Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BaseItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field protected animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

.field private dataItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private footItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private headItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

.field private loadMoreManager:Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;

.field private onItemClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

.field private onItemLongClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

.field private params:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    .line 46
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->params:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    .line 47
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    .line 51
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;)Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    return-object p0
.end method


# virtual methods
.method public addDataItem(ILjava/lang/Object;)V
    .locals 0
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 116
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addDataItems(ILjava/util/List;)V

    return-void
.end method

.method public addDataItem(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 109
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addDataItem(ILjava/lang/Object;)V

    return-void
.end method

.method public addDataItems(ILjava/util/List;)V
    .locals 0
    .param p2    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 130
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addItem(ILjava/util/List;)V

    return-void
.end method

.method public addDataItems(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addDataItems(ILjava/util/List;)V

    return-void
.end method

.method public addFootItem(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 215
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addFootView(Landroid/view/View;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 203
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;

    invoke-direct {v1, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;-><init>(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addFootItem(Ljava/lang/Object;)V

    return-void
.end method

.method public addHeadItem(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 241
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addHeadView(Landroid/view/View;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 229
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    new-instance v1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;

    invoke-direct {v1, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;-><init>(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addHeadItem(Ljava/lang/Object;)V

    return-void
.end method

.method protected addItem(ILjava/util/List;)V
    .locals 1
    .param p2    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 138
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 142
    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v0

    add-int/2addr p1, v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemRangeInserted(II)V

    return-void
.end method

.method public clearAllData()V
    .locals 1

    .line 345
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->clearData()V

    .line 346
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 347
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public clearData()V
    .locals 0

    .line 354
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public enableAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;)V
    .locals 1

    .line 284
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->enableLoadAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;Z)V

    return-void
.end method

.method public enableAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;Z)V
    .locals 0

    .line 294
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->enableLoadAnimation(Lcom/android/camera/ui/dragrecycleview/base/animation/BaseAnimation;Z)V

    return-void
.end method

.method public enableLoadMore(Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 251
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->loadMoreManager:Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;

    .line 252
    invoke-virtual {p1, p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->setAdapter(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;)V

    .line 253
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addFootItem(Ljava/lang/Object;)V

    return-void
.end method

.method public getDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 315
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    return-object p0
.end method

.method public getFootCount()I
    .locals 0

    .line 436
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getHeadCount()I
    .locals 0

    .line 429
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 325
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->headItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr p1, v0

    .line 329
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 330
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 333
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr p1, v0

    .line 334
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 335
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->footItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemCount()I
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getFootCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 3

    .line 381
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getItemType(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    .line 383
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6ca1\u6709\u4e3a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\u627e\u5230\u5bf9\u5e94\u7684item itemView manager\uff0c\u662f\u5426\u6ce8\u518c\u4e86\uff1f"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public moveDataItem(II)Z
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p1, :cond_0

    .line 163
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 164
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemMoved(II)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 407
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 409
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 410
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    .line 412
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 413
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;-><init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;Landroidx/recyclerview/widget/GridLayoutManager;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 38
    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;I)V
    .locals 3

    .line 369
    invoke-virtual {p0, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    .line 370
    iget-object v0, p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->viewHolderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    .line 371
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->params:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItemCount()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->setItemCount(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onItemClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->setClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onItemLongClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

    .line 372
    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->setLongClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    .line 373
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->params:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;

    invoke-virtual {v0, p1, p2, p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;)V

    .line 375
    iget-object p0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/16 v0, -0x79

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 376
    iput-object p2, p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->itemData:Ljava/lang/Object;

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .locals 0

    .line 361
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    invoke-virtual {p0, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getViewHolderManager(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object p0

    .line 362
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    move-result-object p1

    .line 363
    iput-object p0, p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->viewHolderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-object p1
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 38
    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onViewAttachedToWindow(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    return-void
.end method

.method public onViewAttachedToWindow(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 2

    .line 395
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 398
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getViewHolderManager()Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->isFullSpan()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;

    if-eqz v0, :cond_0

    .line 399
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;

    const/4 v1, 0x1

    .line 400
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->setFullSpan(Z)V

    .line 402
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->startAnimation(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    return-void
.end method

.method public register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V
    .locals 0
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "V:",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager<",
            "TT;TV;>;)V"
        }
    .end annotation

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    return-void
.end method

.method public register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;)V
    .locals 0
    .param p1    # Ljava/lang/Class;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "V:",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup<",
            "TT;>;)V"
        }
    .end annotation

    .line 81
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->itemTypeManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;)V

    return-void
.end method

.method public removeDataItem(I)V
    .locals 1

    const/4 v0, 0x1

    .line 176
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->removeDataItem(II)V

    return-void
.end method

.method public removeDataItem(II)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 187
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getHeadCount()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemRangeRemoved(II)V

    return-void
.end method

.method public setAnimDuration(J)V
    .locals 0

    .line 308
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->setAnimDuration(J)V

    return-void
.end method

.method public setDataItems(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setItem(Ljava/util/List;)V

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0
    .param p1    # Landroid/view/animation/Interpolator;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 301
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->animationLoader:Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/animation/AnimationLoader;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method protected setItem(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->dataItems:Ljava/util/List;

    .line 150
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setLoadCompleted(Z)V
    .locals 0

    .line 262
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->loadMoreManager:Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;

    if-eqz p0, :cond_0

    .line 263
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadCompleted(Z)V

    :cond_0
    return-void
.end method

.method public setLoadFailed()V
    .locals 0

    .line 273
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->loadMoreManager:Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;

    if-eqz p0, :cond_0

    .line 274
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/LoadMoreManager;->loadFailed()V

    :cond_0
    return-void
.end method

.method public setOnItemClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 88
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onItemClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

    return-void
.end method

.method public setOnItemLongClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 95
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onItemLongClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

    return-void
.end method
