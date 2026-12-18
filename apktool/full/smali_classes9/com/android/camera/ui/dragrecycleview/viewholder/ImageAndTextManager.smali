.class public Lcom/android/camera/ui/dragrecycleview/viewholder/ImageAndTextManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.source "ImageAndTextManager.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager<",
        "Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;-><init>()V

    return-void
.end method


# virtual methods
.method protected getItemLayoutId()I
    .locals 0

    .line 0
    const p0, 0x7f0c006b

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;)V
    .locals 2
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const v0, 0x7f09035a

    .line 22
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 23
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09018a

    .line 24
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 25
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->getImg()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    const p2, 0x7f09018c

    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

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

    .line 17
    check-cast p2, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageAndTextManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;)V

    return-void
.end method
