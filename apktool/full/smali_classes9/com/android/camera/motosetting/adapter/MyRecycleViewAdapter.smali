.class public Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MyRecycleViewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;,
        Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;",
        ">;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/view/View$OnLongClickListener;"
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mOnItemClickListener:Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mContext:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 16
    check-cast p1, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->onBindViewHolder(Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;I)V
    .locals 2
    .param p1    # Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 44
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 45
    invoke-static {p1}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;->access$000(Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mList:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 55
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mOnItemClickListener:Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;

    if-eqz p0, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 35
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c006e

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 36
    new-instance p2, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$MyViewHolder;-><init>(Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;Landroid/view/View;)V

    .line 37
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object p2
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 62
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mOnItemClickListener:Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, p1, v0}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;->onItemLongClick(Landroid/view/View;I)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeData(I)V
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 29
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setOnItemClickListener(Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->mOnItemClickListener:Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter$OnItemClickListener;

    return-void
.end method
