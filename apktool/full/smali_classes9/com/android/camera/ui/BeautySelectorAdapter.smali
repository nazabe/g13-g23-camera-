.class public Lcom/android/camera/ui/BeautySelectorAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BeautySelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private canChange:Z

.field private mContext:Landroid/content/Context;

.field protected mListItem:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;"
        }
    .end annotation
.end field

.field protected mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

.field protected myposition:I


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x1

    .line 23
    iput v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->myposition:I

    .line 95
    iput-boolean v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->canChange:Z

    .line 34
    iput-object p2, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mContext:Landroid/content/Context;

    .line 35
    iput-object p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getIndex(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->myposition:I

    return-void
.end method

.method public getItemCount()I
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public isChangeBeauty()Z
    .locals 0

    .line 106
    iget-boolean p0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->canChange:Z

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/BeautySelectorAdapter;->onBindViewHolder(Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;I)V
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/android/camera/ui/BeautySelectorAdapter;->isChangeBeauty()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 58
    iget v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->myposition:I

    if-ne p2, v0, :cond_0

    if-eqz p2, :cond_0

    .line 59
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/BeautyItemLayout;->titleText:Landroid/widget/TextView;

    const-string v1, "#ffd100"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 61
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/BeautyItemLayout;->titleText:Landroid/widget/TextView;

    const-string v1, "#A9A9A9"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 63
    :cond_1
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/BeautyItemLayout;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 66
    :cond_2
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/BeautyItemLayout;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 68
    :goto_0
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/BeautyItemLayout;->setKey(Ljava/lang/String;)V

    .line 69
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/BeautyItemLayout;->setText(Ljava/lang/String;)V

    .line 70
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    invoke-virtual {v0, p2}, Lcom/android/camera/ui/BeautyItemLayout;->setPosition(I)V

    .line 71
    iget v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->myposition:I

    if-ne p2, v0, :cond_3

    .line 72
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setSelected(Z)V

    goto :goto_1

    .line 74
    :cond_3
    iget-object v0, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setSelected(Z)V

    .line 76
    :goto_1
    iget-object p1, p1, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    new-instance v0, Lcom/android/camera/ui/BeautySelectorAdapter$1;

    invoke-direct {v0, p0, p2}, Lcom/android/camera/ui/BeautySelectorAdapter$1;-><init>(Lcom/android/camera/ui/BeautySelectorAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/BeautySelectorAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;
    .locals 3

    .line 44
    new-instance p2, Lcom/android/camera/ui/BeautyItemLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/android/camera/ui/BeautyItemLayout;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 47
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/camera/ui/BeautySelectorAdapter;->getItemCount()I

    move-result p0

    div-int/2addr v1, p0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f07019d

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 49
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance p0, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;

    invoke-direct {p0, p2}, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public setChangeBeauty(Z)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 98
    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200bd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SelectorItem;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 100
    :cond_0
    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200be

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/SelectorItem;->setName(Ljava/lang/String;)V

    .line 102
    :goto_0
    iput-boolean p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->canChange:Z

    .line 103
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setOnSelectorItemClickListener(Lcom/android/camera/ui/OnSelectorItemClickListener;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

    return-void
.end method
