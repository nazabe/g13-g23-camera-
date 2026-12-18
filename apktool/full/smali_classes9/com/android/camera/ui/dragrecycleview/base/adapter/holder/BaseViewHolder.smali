.class public Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BaseViewHolder.java"


# instance fields
.field public itemData:Ljava/lang/Object;

.field public viewHolderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getItemData()Ljava/lang/Object;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->itemData:Ljava/lang/Object;

    return-object p0
.end method

.method public getItemPosition()I
    .locals 0

    .line 33
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p0

    return p0
.end method

.method public getViewHolderManager()Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->viewHolderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-object p0
.end method
