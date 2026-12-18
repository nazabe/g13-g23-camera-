.class public abstract Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
.super Ljava/lang/Object;
.source "ViewHolderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$BaseViewModel;,
        Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$ViewModel;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private fullSpan:Z

.field private spanSize:I

.field protected viewModel:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$ViewModel;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$BaseViewModel;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$BaseViewModel;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->viewModel:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$ViewModel;

    return-void
.end method


# virtual methods
.method protected bindView(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;",
            "Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;",
            ")V"
        }
    .end annotation

    .line 67
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-interface {p2}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;->getVisibility()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->setVisibility(Landroid/view/View;I)V

    return-void
.end method

.method protected abstract getItemLayoutId()I
    .annotation build Landroidx/annotation/LayoutRes;
    .end annotation
.end method

.method protected getItemView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->viewModel:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$ViewModel;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getItemLayoutId()I

    move-result p0

    invoke-interface {v0, p1, p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager$ViewModel;->getItemView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 86
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p0

    return p0
.end method

.method public getSpanSize(I)I
    .locals 1

    .line 150
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->spanSize:I

    if-lez v0, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->isFullSpan()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method protected getView(Landroid/view/View;I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroid/view/View;",
            "I)TT;"
        }
    .end annotation

    .line 115
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "I)TT;"
        }
    .end annotation

    .line 124
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public isClickable()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isFullSpan()Z
    .locals 0

    .line 138
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->fullSpan:Z

    return p0
.end method

.method public abstract onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;TT;)V"
        }
    .end annotation
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;)V
    .locals 2
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;TT;",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;",
            ")V"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->getClickListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->getLongClickListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 60
    :cond_0
    instance-of p3, p2, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    if-eqz p3, :cond_1

    .line 61
    move-object p3, p2

    check-cast p3, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    invoke-virtual {p0, p1, p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->bindView(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;)V

    .line 63
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public abstract onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")TV;"
        }
    .end annotation
.end method

.method public setFullSpan(Z)V
    .locals 0

    .line 131
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->fullSpan:Z

    return-void
.end method

.method public setSpanSize(I)V
    .locals 0

    .line 157
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->spanSize:I

    return-void
.end method

.method protected setVisibility(Landroid/view/View;I)V
    .locals 1

    const/16 p0, 0xa

    if-ne p2, p0, :cond_0

    const/4 p0, 0x0

    .line 74
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 75
    instance-of p2, p1, Landroid/widget/RelativeLayout;

    if-eqz p2, :cond_1

    const p2, 0x7f09019d

    .line 76
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    const p2, 0x7f09018c

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
