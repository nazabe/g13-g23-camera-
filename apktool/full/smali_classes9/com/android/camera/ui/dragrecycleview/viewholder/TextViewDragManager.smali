.class public Lcom/android/camera/ui/dragrecycleview/viewholder/TextViewDragManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.source "TextViewDragManager.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager<",
        "Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;",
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
    const p0, 0x7f0c0073

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;)V
    .locals 1
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const v0, 0x7f09035a

    .line 20
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 21
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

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
    check-cast p2, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/viewholder/TextViewDragManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;)V

    return-void
.end method
