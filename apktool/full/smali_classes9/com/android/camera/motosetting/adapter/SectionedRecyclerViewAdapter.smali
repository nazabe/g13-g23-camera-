.class public abstract Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SectionedRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<H:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "VH:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "F:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CAM_SectionedRecyclerViewAdapter"


# instance fields
.field private count:I

.field private isFooter:[Z

.field private isHeader:[Z

.field private positionWithinSection:[I

.field private sectionForPosition:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    .line 41
    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    .line 42
    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isHeader:[Z

    .line 43
    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isFooter:[Z

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->count:I

    .line 48
    new-instance v0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;-><init>(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setupIndices()V

    return-void
.end method

.method private allocateAuxiliaryArrays(I)V
    .locals 1

    .line 108
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    .line 109
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    .line 110
    new-array v0, p1, [Z

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isHeader:[Z

    .line 111
    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isFooter:[Z

    return-void
.end method

.method private countItems()I
    .locals 5

    .line 79
    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getSectionCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 82
    invoke-virtual {p0, v1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getItemCountForSection(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->hasFooterInSection(I)Z

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method private precomputeIndices()V
    .locals 11

    .line 88
    invoke-virtual {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getSectionCount()I

    move-result v0

    const/4 v1, 0x0

    move v8, v1

    move v9, v8

    :goto_0
    if-ge v8, v0, :cond_2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v3, v9

    move v6, v8

    .line 92
    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setPrecomputedItem(IZZII)V

    add-int/lit8 v9, v9, 0x1

    move v10, v1

    .line 95
    :goto_1
    invoke-virtual {p0, v8}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getItemCountForSection(I)I

    move-result v2

    if-ge v10, v2, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move v3, v9

    move v6, v8

    move v7, v10

    .line 96
    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setPrecomputedItem(IZZII)V

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 100
    :cond_0
    invoke-virtual {p0, v8}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->hasFooterInSection(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v2, p0

    move v3, v9

    move v6, v8

    .line 101
    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setPrecomputedItem(IZZII)V

    add-int/lit8 v9, v9, 0x1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setPrecomputedItem(IZZII)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isHeader:[Z

    aput-boolean p2, v0, p1

    .line 116
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isFooter:[Z

    aput-boolean p3, p2, p1

    .line 117
    iget-object p2, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    aput p4, p2, p1

    .line 118
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    aput p5, p0, p1

    return-void
.end method

.method private setupIndices()V
    .locals 1

    .line 72
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->countItems()I

    move-result v0

    iput v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->count:I

    .line 73
    invoke-direct {p0, v0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->allocateAuxiliaryArrays(I)V

    .line 74
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->precomputeIndices()V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->count:I

    return p0
.end method

.method protected abstract getItemCountForSection(I)I
.end method

.method public getItemId(I)J
    .locals 0

    .line 0
    int-to-long p0, p1

    return-wide p0
.end method

.method public getItemPosition(I)I
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    aget p0, p0, p1

    return p0
.end method

.method public getItemViewType(I)I
    .locals 3

    .line 153
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    if-nez v0, :cond_0

    .line 154
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setupIndices()V

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    aget v0, v0, p1

    .line 158
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    aget v1, v1, p1

    .line 160
    invoke-virtual {p0, p1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionHeaderPosition(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 161
    invoke-virtual {p0, v0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getSectionHeaderViewType(I)I

    move-result p0

    return p0

    .line 162
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionFooterPosition(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 163
    invoke-virtual {p0, v0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getSectionFooterViewType(I)I

    move-result p0

    return p0

    .line 165
    :cond_2
    invoke-virtual {p0, v0, v1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->getSectionItemViewType(II)I

    move-result p0

    return p0
.end method

.method protected abstract getSectionCount()I
.end method

.method protected getSectionFooterViewType(I)I
    .locals 0

    .line 0
    const/4 p0, -0x2

    return p0
.end method

.method protected getSectionHeaderViewType(I)I
    .locals 0

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method protected getSectionItemViewType(II)I
    .locals 0

    .line 0
    const/4 p0, -0x3

    return p0
.end method

.method protected abstract hasFooterInSection(I)Z
.end method

.method public isSectionFooterPosition(I)Z
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isFooter:[Z

    if-nez v0, :cond_0

    .line 197
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setupIndices()V

    .line 199
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isFooter:[Z

    aget-boolean p0, p0, p1

    return p0
.end method

.method protected isSectionFooterViewType(I)Z
    .locals 0

    .line 0
    const/4 p0, -0x2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isSectionHeaderPosition(I)Z
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isHeader:[Z

    if-nez v0, :cond_0

    .line 187
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setupIndices()V

    .line 189
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isHeader:[Z

    aget-boolean p0, p0, p1

    return p0
.end method

.method protected isSectionHeaderViewType(I)Z
    .locals 0

    .line 0
    const/4 p0, -0x1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 54
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->setupIndices()V

    return-void
.end method

.method protected abstract onBindItemViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;II)V"
        }
    .end annotation
.end method

.method protected abstract onBindSectionFooterViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TF;I)V"
        }
    .end annotation
.end method

.method protected abstract onBindSectionHeaderViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TH;I)V"
        }
    .end annotation
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->sectionForPosition:[I

    aget v0, v0, p2

    .line 139
    iget-object v1, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->positionWithinSection:[I

    aget v1, v1, p2

    .line 140
    invoke-virtual {p0, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionHeaderPosition(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 141
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onBindSectionHeaderViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    goto :goto_0

    .line 142
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionFooterPosition(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 143
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onBindSectionFooterViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    goto :goto_0

    .line 145
    :cond_1
    invoke-virtual {p0, p1, v0, v1}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onBindItemViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V

    :goto_0
    return-void
.end method

.method protected abstract onCreateItemViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation
.end method

.method protected abstract onCreateSectionFooterViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TF;"
        }
    .end annotation
.end method

.method protected abstract onCreateSectionHeaderViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TH;"
        }
    .end annotation
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 1

    .line 125
    invoke-virtual {p0, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionHeaderViewType(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onCreateSectionHeaderViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->isSectionFooterViewType(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onCreateSectionFooterViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    goto :goto_0

    .line 130
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->onCreateItemViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    :goto_0
    return-object p0
.end method
