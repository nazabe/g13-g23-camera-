.class public Lcom/android/camera/ui/dragrecycleview/viewholder/ImageViewManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.source "ImageViewManager.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager<",
        "Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;-><init>()V

    return-void
.end method


# virtual methods
.method protected getItemLayoutId()I
    .locals 0

    .line 0
    const p0, 0x7f0c006a

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;)V
    .locals 1
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const v0, 0x7f09018a

    .line 20
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    .line 21
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;->getImg()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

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

    .line 15
    check-cast p2, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageViewManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;)V

    return-void
.end method
