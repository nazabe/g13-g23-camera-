.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.source "DragTabRecycleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RecyclerViewManager"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager<",
        "Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;",
        ">;"
    }
.end annotation


# instance fields
.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;"
        }
    .end annotation
.end field

.field private indexPosition:I

.field private itemLayoutResId:I

.field private lastView:Landroid/view/View;

.field private layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field final synthetic this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/dragrecycleview/entity/Subject;",
            ">;",
            "Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
            "I)V"
        }
    .end annotation

    .line 544
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;-><init>()V

    .line 545
    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->datas:Ljava/util/List;

    .line 546
    iput-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 547
    iput p4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->itemLayoutResId:I

    return-void
.end method


# virtual methods
.method protected getItemLayoutId()I
    .locals 1

    .line 735
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    instance-of v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    const p0, 0x7f0c0071

    return p0

    .line 737
    :cond_0
    instance-of p0, p0, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    if-eqz p0, :cond_1

    const p0, 0x7f0c006f

    return p0

    :cond_1
    const p0, 0x7f0c0070

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;)V
    .locals 2
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 p2, 0x0

    .line 714
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V

    .line 715
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v0, 0x7f09019b

    invoke-virtual {p0, p2, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 716
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f09019a

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    .line 717
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 726
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemPosition()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    const p0, 0x7f12084f

    .line 727
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 729
    :cond_0
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 531
    check-cast p2, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;)V

    return-void
.end method

.method protected onCreateViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 5
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 552
    invoke-super {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;->onCreateViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    .line 553
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    instance-of v0, v0, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 554
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 555
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, -0x1

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 557
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->addVerticalView(Landroid/view/View;)V

    const v1, 0x7f09019c

    .line 558
    invoke-virtual {p0, p1, v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 560
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 561
    new-instance v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$1;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;)V

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 577
    new-instance v1, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-direct {v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;-><init>()V

    .line 578
    new-instance v2, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->itemLayoutResId:I

    invoke-direct {v2, v3, v4}, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;-><init>(Landroid/content/Context;I)V

    const-class v3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v1, v3, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->register(Ljava/lang/Class;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V

    .line 579
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->datas:Ljava/util/List;

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v2, v3, v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getItemList(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setDataItems(Ljava/util/List;)V

    .line 580
    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 582
    new-instance v2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;

    invoke-direct {v2, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;)V

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setOnItemLongClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;)V

    .line 596
    new-instance v2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;

    invoke-direct {v2, p0, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;Ljava/lang/Boolean;)V

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->setOnItemClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;)V

    .line 630
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    instance-of v0, v0, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    if-eqz v0, :cond_0

    .line 631
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;-><init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_0
    return-void
.end method
