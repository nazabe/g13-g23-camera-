.class public Lcom/android/camera/ui/SelectorAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/SelectorAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/ui/SelectorAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private canChange:Z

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

    .line 29
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/android/camera/ui/SelectorAdapter;->canChange:Z

    .line 30
    iput-object p1, p0, Lcom/android/camera/ui/SelectorAdapter;->mListItem:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getIndex(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/android/camera/ui/SelectorAdapter;->myposition:I

    return-void
.end method

.method public getItemCount()I
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/android/camera/ui/SelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public isChangeBeauty()Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Lcom/android/camera/ui/SelectorAdapter;->canChange:Z

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 17
    check-cast p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/SelectorAdapter;->onBindViewHolder(Lcom/android/camera/ui/SelectorAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/SelectorAdapter$ViewHolder;I)V
    .locals 2

    .line 51
    invoke-virtual {p0}, Lcom/android/camera/ui/SelectorAdapter;->isChangeBeauty()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 52
    iget v0, p0, Lcom/android/camera/ui/SelectorAdapter;->myposition:I

    if-ne p2, v0, :cond_0

    .line 53
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/ItemLayout;->titleText:Landroid/widget/TextView;

    const-string v1, "#ffd100"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 55
    :cond_0
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/ItemLayout;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    :goto_0
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/SelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ItemLayout;->setKey(Ljava/lang/String;)V

    goto :goto_1

    .line 59
    :cond_1
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/ItemLayout;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v0, v0, Lcom/android/camera/ui/ItemLayout;->valueText:Landroid/widget/TextView;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    :goto_1
    iget-object v0, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    iget-object v1, p0, Lcom/android/camera/ui/SelectorAdapter;->mListItem:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/camera/ui/ItemLayout;->setName(Ljava/lang/String;)V

    .line 63
    iget-object p1, p1, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    new-instance v0, Lcom/android/camera/ui/SelectorAdapter$1;

    invoke-direct {v0, p0, p2}, Lcom/android/camera/ui/SelectorAdapter$1;-><init>(Lcom/android/camera/ui/SelectorAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 17
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/SelectorAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/SelectorAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/ui/SelectorAdapter$ViewHolder;
    .locals 3

    .line 38
    new-instance p2, Lcom/android/camera/ui/ItemLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/android/camera/ui/ItemLayout;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 41
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/camera/ui/SelectorAdapter;->getItemCount()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    div-int/2addr v1, p0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 42
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070196

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 43
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance p0, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;

    invoke-direct {p0, p2}, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public setChangeBeauty(Z)V
    .locals 0

    .line 85
    iput-boolean p1, p0, Lcom/android/camera/ui/SelectorAdapter;->canChange:Z

    .line 86
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setOnSelectorItemClickListener(Lcom/android/camera/ui/OnSelectorItemClickListener;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/android/camera/ui/SelectorAdapter;->mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

    return-void
.end method
