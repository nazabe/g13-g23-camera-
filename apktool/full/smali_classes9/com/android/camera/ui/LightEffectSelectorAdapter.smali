.class public Lcom/android/camera/ui/LightEffectSelectorAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "LightEffectSelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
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
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/ui/SelectorItem;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->myposition:I

    .line 33
    iput-object p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListItem:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getIndex(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->myposition:I

    return-void
.end method

.method public getItemCount()I
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/LightEffectSelectorAdapter;->onBindViewHolder(Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;I)V
    .locals 2

    .line 56
    iget-object v0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/LightEffectItemLayout;->setKey(Ljava/lang/String;)V

    .line 57
    iget-object v0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget v1, v1, Lcom/android/camera/ui/SelectorItem;->imageView:I

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/LightEffectItemLayout;->setImageResource(I)V

    .line 58
    iget-object v0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/LightEffectItemLayout;->setText(Ljava/lang/String;)V

    .line 59
    iget v0, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->myposition:I

    if-ne p2, v0, :cond_0

    .line 60
    iget-object v0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/LightEffectItemLayout;->setSelected(Z)V

    goto :goto_0

    .line 62
    :cond_0
    iget-object v0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/LightEffectItemLayout;->setSelected(Z)V

    .line 64
    :goto_0
    iget-object p1, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    new-instance v0, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;

    invoke-direct {v0, p0, p2}, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;-><init>(Lcom/android/camera/ui/LightEffectSelectorAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/LightEffectSelectorAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;
    .locals 2

    .line 42
    new-instance p0, Lcom/android/camera/ui/LightEffectItemLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/camera/ui/LightEffectItemLayout;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 45
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07019d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 46
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/4 p1, 0x0

    const/16 v0, 0x17

    .line 47
    invoke-virtual {p2, p1, p1, v0, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 48
    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    new-instance p1, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public setOnSelectorItemClickListener(Lcom/android/camera/ui/OnSelectorItemClickListener;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

    return-void
.end method
