.class public Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.source "ImageTextDragManager.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager<",
        "Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;",
        ">;"
    }
.end annotation


# instance fields
.field private layoutResId:I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;-><init>()V

    .line 26
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;->layoutResId:I

    .line 27
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected getItemLayoutId()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;->layoutResId:I

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;)V
    .locals 2
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const v0, 0x7f09019d

    .line 33
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v0, 0x7f09035a

    .line 34
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 35
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09018a

    .line 36
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    .line 37
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getImage()I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getImage()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 38
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getImage()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 40
    :cond_0
    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->isShow()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 41
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    .line 44
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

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

    .line 21
    check-cast p2, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/viewholder/ImageTextDragManager;->onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;)V

    return-void
.end method
