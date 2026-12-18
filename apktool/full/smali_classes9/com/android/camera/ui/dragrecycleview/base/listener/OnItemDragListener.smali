.class public abstract Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;
.super Ljava/lang/Object;
.source "OnItemDragListener.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OnItemDragListener"

.field public static final VIEW_VISIBLE_ROUND:I = 0xa


# instance fields
.field protected dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

.field protected horizontalLimit:F

.field protected horizontalScrollMaxSpeed:I

.field protected originalItemPosition:I

.field protected originalRecyclerPosition:I

.field protected verticalLimit:F

.field protected verticalScrollMaxSpeed:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    .line 36
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->horizontalScrollMaxSpeed:I

    const/16 v0, 0xa

    .line 37
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->verticalScrollMaxSpeed:I

    const/high16 v0, 0x42c80000    # 100.0f

    .line 38
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->horizontalLimit:F

    const/high16 v0, 0x43480000    # 200.0f

    .line 39
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->verticalLimit:F

    return-void
.end method

.method private getItemDrag(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;
    .locals 0

    .line 238
    instance-of p0, p1, Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;

    if-eqz p0, :cond_0

    .line 239
    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private isItemCanChangeRecycler(Ljava/lang/Object;)Z
    .locals 0

    .line 223
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getItemDrag(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 224
    invoke-interface {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;->isCanChangeRecycler()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isItemCanDrag(Ljava/lang/Object;)Z
    .locals 0

    .line 233
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getItemDrag(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 234
    invoke-interface {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;->isCanDrag()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isItemCanMove(Ljava/lang/Object;)Z
    .locals 0

    .line 228
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getItemDrag(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 229
    invoke-interface {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;->isCanMove()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public calcHorizontalScrollDistance(Landroid/view/View;II)I
    .locals 0

    .line 334
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollHorizontalDirect(II)I

    move-result p3

    if-gez p3, :cond_0

    .line 337
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result p1

    int-to-float p2, p2

    sub-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result p2

    div-float/2addr p1, p2

    .line 338
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalScrollMaxSpeed()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollDistance(FI)I

    move-result p0

    neg-int p0, p0

    goto :goto_0

    :cond_0
    if-lez p3, :cond_1

    .line 340
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result p2

    add-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result p2

    div-float/2addr p1, p2

    .line 341
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalScrollMaxSpeed()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollDistance(FI)I

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected calcScrollDistance(FI)I
    .locals 1

    .line 0
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_0

    move p1, p0

    :cond_0
    int-to-float p0, p2

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method protected calcScrollHorizontalDirect(II)I
    .locals 1

    int-to-float p1, p1

    .line 383
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    int-to-float p2, p2

    .line 385
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getHorizontalLimit()F

    move-result p0

    sub-float/2addr p2, p0

    cmpl-float p0, p1, p2

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method protected calcScrollVerticalDirect(II)I
    .locals 1

    int-to-float p1, p1

    .line 398
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    int-to-float p2, p2

    .line 400
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result p0

    sub-float/2addr p2, p0

    cmpl-float p0, p1, p2

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public calcVerticalScrollDistance(Landroid/view/View;II)I
    .locals 0

    .line 352
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {p0, p3, p2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollVerticalDirect(II)I

    move-result p2

    if-gez p2, :cond_0

    .line 355
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result p1

    int-to-float p2, p3

    sub-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result p2

    div-float/2addr p1, p2

    .line 356
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalScrollMaxSpeed()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollDistance(FI)I

    move-result p0

    neg-int p0, p0

    goto :goto_0

    :cond_0
    if-lez p2, :cond_1

    .line 358
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    sub-int/2addr p3, p1

    int-to-float p1, p3

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result p2

    add-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalLimit()F

    move-result p2

    div-float/2addr p1, p2

    .line 359
    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getVerticalScrollMaxSpeed()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcScrollDistance(FI)I

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getHorizontalLimit()F
    .locals 1

    .line 314
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->horizontalLimit:F

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    div-float/2addr v0, p0

    return v0
.end method

.method public getHorizontalScrollMaxSpeed()I
    .locals 1

    .line 298
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->horizontalScrollMaxSpeed:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    div-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method public getMoveLimit()F
    .locals 0

    .line 0
    const/high16 p0, 0x3f000000    # 0.5f

    return p0
.end method

.method public getScale()F
    .locals 0

    .line 0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public getVerticalLimit()F
    .locals 1

    .line 323
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->verticalLimit:F

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    div-float/2addr v0, p0

    return v0
.end method

.method public getVerticalScrollMaxSpeed()I
    .locals 1

    .line 305
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->verticalScrollMaxSpeed:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    div-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method public onDragFinish(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    const/4 p2, 0x0

    invoke-interface {p0, p2}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;->setVisibility(I)V

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 57
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 58
    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    .line 61
    instance-of p1, p0, Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_0

    .line 62
    check-cast p0, Landroid/widget/RelativeLayout;

    const p1, 0x7f09019d

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f09018c

    .line 63
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onDragStart(I)V
    .locals 0

    .line 0
    return-void
.end method

.method public onDrawFloatView(Landroid/view/View;)V
    .locals 0

    const p0, 0x3f733333    # 0.95f

    .line 412
    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleX(F)V

    .line 413
    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleY(F)V

    const p0, 0x3f666666    # 0.9f

    .line 414
    invoke-virtual {p1, p0}, Landroid/view/View;->setRotation(F)V

    const p0, 0x3f4ccccd    # 0.8f

    .line 415
    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public onItemChanged(Landroidx/recyclerview/widget/RecyclerView;III)Z
    .locals 0

    .line 212
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 214
    invoke-virtual {p1, p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->isItemCanMove(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 218
    :cond_0
    invoke-virtual {p1, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->moveDataItem(II)Z

    const/4 p0, 0x1

    return p0
.end method

.method public onItemChangedPosition(Landroidx/recyclerview/widget/RecyclerView;III)I
    .locals 0

    .line 0
    return p3
.end method

.method public onItemSelected(Landroid/view/View;I)Z
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->isItemCanDrag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->originalItemPosition:I

    .line 188
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    const/4 v0, 0x4

    invoke-interface {p2, v0}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;->setVisibility(I)V

    .line 193
    instance-of p2, p1, Landroid/widget/RelativeLayout;

    if-eqz p2, :cond_0

    .line 194
    check-cast p1, Landroid/widget/RelativeLayout;

    const p2, 0x7f09019d

    .line 195
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    const p2, 0x7f09018c

    .line 196
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 199
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->isItemCanDrag(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public onRecyclerChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)Z
    .locals 3

    .line 118
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->isItemCanChangeRecycler(Ljava/lang/Object;)Z

    move-result p1

    const/4 p6, 0x0

    if-nez p1, :cond_0

    return p6

    .line 121
    :cond_0
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 122
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 123
    invoke-virtual {p1, p5}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 125
    invoke-direct {p0, v1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->isItemCanMove(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return p6

    .line 129
    :cond_1
    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItemCount()I

    move-result v0

    if-gt v0, p4, :cond_2

    return p6

    :cond_2
    const/4 v0, 0x2

    if-ne p7, v0, :cond_4

    if-eqz v1, :cond_3

    if-eqz p5, :cond_3

    .line 133
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p3

    if-ne p5, p3, :cond_4

    :cond_3
    return p6

    .line 138
    :cond_4
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    instance-of v0, p3, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    if-eqz v0, :cond_5

    if-nez p7, :cond_5

    return p6

    .line 158
    :cond_5
    invoke-virtual {p1, p5, p3}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->addDataItem(ILjava/lang/Object;)V

    .line 159
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    const/16 p1, 0xa

    invoke-interface {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;->setVisibility(I)V

    .line 162
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 164
    invoke-virtual {p2, p4}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    if-eqz p1, :cond_6

    .line 166
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 167
    instance-of p2, p1, Landroid/widget/RelativeLayout;

    if-eqz p2, :cond_6

    const p2, 0x7f09019d

    .line 168
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p6}, Landroid/view/View;->setVisibility(I)V

    const p2, 0x7f09018c

    .line 169
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 172
    :cond_6
    invoke-virtual {p0, p4}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->removeDataItem(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onRecyclerChangedItemPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)I
    .locals 0

    .line 0
    return p4
.end method

.method public onRecyclerChangedRecyclerPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)I
    .locals 0

    .line 0
    return p6
.end method

.method public onRecyclerSelected(Landroidx/recyclerview/widget/RecyclerView;I)Z
    .locals 0

    .line 101
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->originalRecyclerPosition:I

    const/4 p0, 0x1

    return p0
.end method

.method public setItemViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 1
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 82
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemData()Ljava/lang/Object;

    move-result-object p1

    .line 83
    instance-of v0, p1, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    if-eqz v0, :cond_0

    .line 84
    check-cast p1, Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->dragItemData:Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;

    return-void

    .line 88
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6570\u636e\u6e90\u5fc5\u987b\u5b9e\u73b0ItemData\u63a5\u53e3"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
