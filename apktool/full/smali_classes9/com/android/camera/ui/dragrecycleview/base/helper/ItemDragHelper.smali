.class public Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;
.super Ljava/lang/Object;
.source "ItemDragHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$EmptyDragListener;
    }
.end annotation


# static fields
.field public static final NONE:I = -0x1


# instance fields
.field private dragAddItemPos:I

.field private dragItemBelongRecyclerPos:I

.field private dragItemBelongRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

.field private dragTitle:Ljava/lang/String;

.field private floatViewHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;

.field private horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field private isDrag:Z

.field private itemViewHeight:I

.field private lastItemPos:I

.field private lastRecyclerPos:I

.field private lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private lastTouchRawX:F

.field private lastTouchRawY:F

.field private recyclerPos:I

.field private final scrollRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$EmptyDragListener;

    invoke-direct {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$EmptyDragListener;-><init>()V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    const/4 v0, -0x1

    .line 49
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    .line 51
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    .line 396
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;

    invoke-direct {v0, p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;-><init>(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)V

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollRunnable:Ljava/lang/Runnable;

    .line 68
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 69
    new-instance p1, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;

    invoke-direct {p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;-><init>()V

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->floatViewHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F
    .locals 0

    .line 41
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F
    .locals 0

    .line 41
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawY:F

    return p0
.end method

.method static synthetic access$300(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;Landroidx/recyclerview/widget/RecyclerView;II)Z
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollIfNecessary(Landroidx/recyclerview/widget/RecyclerView;II)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    return p0
.end method

.method static synthetic access$600(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;FF)Z
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->moveIfNecessary(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Ljava/lang/Runnable;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method private calcItemPositionWhenChangeRecycler(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;IFF)I
    .locals 0

    const/4 p4, -0x1

    if-ne p3, p4, :cond_0

    .line 354
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 357
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    .line 358
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getMoveLimit()F

    move-result p0

    mul-float/2addr p2, p0

    add-float/2addr p1, p2

    cmpg-float p0, p1, p5

    if-gez p0, :cond_1

    add-int/lit8 p3, p3, 0x1

    :cond_1
    :goto_0
    return p3
.end method

.method private getDragItemBelong(Ljava/lang/String;)I
    .locals 0

    .line 115
    sget-object p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->videoTitles:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method private getTargetItemPos(Landroid/view/View;FII)I
    .locals 0

    .line 446
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByChildView(Landroid/view/View;)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return p1

    .line 452
    :cond_0
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    if-ne p1, p0, :cond_2

    if-eq p3, p4, :cond_1

    goto :goto_0

    :cond_1
    return p2

    :cond_2
    :goto_0
    return p1
.end method

.method private initParams()V
    .locals 1

    const/4 v0, -0x1

    .line 127
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method private isChangeRecyclerView(II)Z
    .locals 0

    .line 0
    if-eq p1, p2, :cond_0

    const/4 p0, -0x1

    if-eq p1, p0, :cond_0

    if-eq p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isCurrPosition(FLandroid/view/View;)Z
    .locals 0

    .line 486
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p0

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p0

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isItemNeedChange(Landroid/view/View;IIF)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 v1, -0x1

    if-eq p2, v1, :cond_3

    if-eq p3, v1, :cond_3

    if-ne p2, p3, :cond_0

    goto :goto_0

    .line 467
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    .line 469
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getMoveLimit()F

    move-result p0

    mul-float/2addr p1, p0

    add-float/2addr v1, p1

    float-to-int p0, v1

    const/4 p1, 0x1

    if-le p2, p3, :cond_2

    int-to-float p0, p0

    cmpg-float p0, p4, p0

    if-gez p0, :cond_1

    move v0, p1

    :cond_1
    return v0

    :cond_2
    int-to-float p0, p0

    cmpl-float p0, p4, p0

    if-lez p0, :cond_3

    move v0, p1

    :cond_3
    :goto_0
    return v0
.end method

.method private isSelectedChildView(II)Z
    .locals 0

    .line 0
    const/4 p0, -0x1

    if-ne p1, p0, :cond_0

    if-eq p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isSelectedRecyclerView(II)Z
    .locals 0

    .line 0
    const/4 p0, -0x1

    if-ne p1, p0, :cond_0

    if-eq p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private moveIfNecessary(FF)Z
    .locals 23

    move-object/from16 v6, p0

    move/from16 v0, p1

    move/from16 v1, p2

    .line 209
    iget-object v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6, v2, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v2

    .line 210
    iget-object v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v4, 0x0

    aget v5, v2, v4

    const/4 v7, 0x1

    aget v2, v2, v7

    invoke-virtual {v3, v5, v2}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v2

    .line 211
    invoke-virtual {v6, v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByChildView(Landroid/view/View;)I

    move-result v14

    .line 213
    invoke-virtual {v6, v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->findRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v15

    const/4 v13, -0x1

    if-eq v14, v13, :cond_b

    if-nez v15, :cond_0

    goto/16 :goto_3

    .line 222
    :cond_0
    invoke-virtual {v6, v15, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v0

    .line 223
    aget v4, v0, v4

    .line 224
    aget v12, v0, v7

    .line 225
    invoke-virtual {v15, v4, v12}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v11

    .line 226
    iget v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    invoke-direct {v6, v11, v12, v0, v14}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getTargetItemPos(Landroid/view/View;FII)I

    move-result v3

    .line 229
    iget v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    invoke-direct {v6, v0, v14}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isSelectedRecyclerView(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {v0, v15, v14}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onRecyclerSelected(Landroidx/recyclerview/widget/RecyclerView;I)Z

    .line 231
    iput v14, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    .line 232
    iput-object v15, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    goto/16 :goto_1

    .line 233
    :cond_1
    iget v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    invoke-direct {v6, v0, v14}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isChangeRecyclerView(II)Z

    move-result v0

    if-eqz v0, :cond_7

    move-object/from16 v0, p0

    move-object v1, v15

    move-object v2, v11

    move v5, v12

    .line 234
    invoke-direct/range {v0 .. v5}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->calcItemPositionWhenChangeRecycler(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;IFF)I

    move-result v0

    if-eq v0, v13, :cond_3

    .line 238
    iget-object v8, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget-object v9, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    move-object v10, v15

    move-object v4, v11

    move v11, v1

    move v1, v12

    move v12, v0

    move v5, v13

    move v13, v2

    invoke-virtual/range {v8 .. v14}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onRecyclerChangedRecyclerPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)I

    move-result v2

    .line 241
    iget-object v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget-object v8, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v9, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v10, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    move-object v11, v15

    move-object v15, v3

    move-object/from16 v16, v8

    move-object/from16 v17, v11

    move/from16 v18, v9

    move/from16 v19, v0

    move/from16 v20, v10

    move/from16 v21, v2

    invoke-virtual/range {v15 .. v21}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onRecyclerChangedItemPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)I

    move-result v3

    .line 243
    iget-object v15, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget-object v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v8, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v9, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v10, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    move-object/from16 v16, v0

    move-object/from16 v17, v8

    move-object/from16 v18, v11

    move/from16 v19, v9

    move/from16 v20, v3

    move/from16 v21, v10

    move/from16 v22, v2

    invoke-virtual/range {v15 .. v22}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onRecyclerChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)Z

    move-result v0

    if-nez v0, :cond_2

    return v7

    .line 250
    :cond_2
    iput v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    .line 251
    iput-object v11, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 253
    iput v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    goto :goto_2

    :cond_3
    move-object v4, v11

    move v1, v12

    move v5, v13

    move-object v11, v15

    const/4 v2, 0x2

    if-eq v14, v2, :cond_6

    .line 255
    iget v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    iget v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerPos:I

    if-eq v2, v3, :cond_6

    if-ne v3, v5, :cond_4

    goto :goto_0

    .line 258
    :cond_4
    iget-object v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    iput v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragAddItemPos:I

    .line 260
    iget-object v12, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget-object v13, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v14, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v15, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v8, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    iget v9, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerPos:I

    move/from16 v16, v3

    move/from16 v17, v2

    move/from16 v18, v8

    move/from16 v19, v9

    invoke-virtual/range {v12 .. v19}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onRecyclerChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;IIII)Z

    move-result v3

    if-nez v3, :cond_5

    return v7

    .line 267
    :cond_5
    iget v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerPos:I

    iput v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    .line 268
    iget-object v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 270
    iput v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    move v3, v0

    goto :goto_2

    :cond_6
    :goto_0
    return v7

    :cond_7
    :goto_1
    move-object v4, v11

    move v1, v12

    move v5, v13

    move-object v11, v15

    :goto_2
    if-ne v3, v5, :cond_8

    return v7

    .line 280
    :cond_8
    iget v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    invoke-direct {v6, v4, v0, v3, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isItemNeedChange(Landroid/view/View;IIF)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 281
    iget-object v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget v1, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    invoke-virtual {v0, v11, v1, v3, v2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onItemChangedPosition(Landroidx/recyclerview/widget/RecyclerView;III)I

    move-result v0

    .line 283
    iget-object v1, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget v2, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    iget v3, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    invoke-virtual {v1, v11, v2, v0, v3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onItemChanged(Landroidx/recyclerview/widget/RecyclerView;III)Z

    move-result v1

    if-nez v1, :cond_9

    return v7

    .line 287
    :cond_9
    invoke-direct {v6, v11, v4, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollToRightPositionWhenItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;I)V

    .line 289
    iput v0, v6, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    :cond_a
    return v7

    :cond_b
    :goto_3
    return v4
.end method

.method private scrollIfNecessary(Landroidx/recyclerview/widget/RecyclerView;II)Z
    .locals 3

    .line 417
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 421
    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 424
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 425
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {v2, p1, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcHorizontalScrollDistance(Landroid/view/View;II)I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v1

    .line 427
    :goto_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 428
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->calcVerticalScrollDistance(Landroid/view/View;II)I

    move-result p0

    goto :goto_1

    :cond_2
    move p0, v1

    :goto_1
    if-nez v2, :cond_3

    if-eqz p0, :cond_4

    .line 434
    :cond_3
    invoke-virtual {p1, v2, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    :cond_4
    if-nez v2, :cond_5

    if-eqz p0, :cond_6

    :cond_5
    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method private scrollRunnableStart()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    .line 183
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 184
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 185
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    :cond_0
    return-void
.end method

.method private scrollToRightPositionWhenItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;I)V
    .locals 3

    .line 299
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 300
    instance-of v1, v0, Landroidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler;

    if-eqz v1, :cond_1

    .line 301
    invoke-static {v0}, Landroidx/recyclerview/widget/OrientationHelper;->createVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;

    move-result-object v1

    .line 302
    invoke-virtual {v1, p2}, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I

    move-result v2

    .line 303
    invoke-virtual {v1, p2}, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I

    move-result p2

    .line 304
    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 305
    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    if-le v1, p3, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->itemViewHeight:I

    sub-int v2, p2, v1

    .line 304
    :goto_0
    invoke-virtual {v0, p3, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    .line 309
    :cond_1
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    if-eqz p0, :cond_2

    if-nez p3, :cond_3

    :cond_2
    const/4 p0, 0x0

    .line 310
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_3
    return-void
.end method

.method private stopDrag()V
    .locals 4

    .line 190
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    if-eqz v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastRecyclerPos:I

    iget v3, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onDragFinish(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 192
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->floatViewHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->removeView()V

    :cond_0
    const/4 v0, 0x0

    .line 195
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    return-void
.end method


# virtual methods
.method protected findRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 377
    :cond_0
    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_1

    .line 378
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    return-object p1

    .line 379
    :cond_1
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 380
    check-cast p1, Landroid/view/ViewGroup;

    .line 382
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 383
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->findRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v3

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public getHorizontalRecycler()Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F
    .locals 4

    const/4 v0, 0x2

    new-array v1, v0, [F

    new-array v0, v0, [I

    .line 320
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    const/4 v2, 0x0

    aget v3, v0, v2

    int-to-float v3, v3

    sub-float/2addr p2, v3

    aput p2, v1, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    int-to-float v0, v0

    sub-float/2addr p3, v0

    aput p3, v1, v3

    .line 325
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p3

    div-float/2addr p2, p3

    aput p2, v1, v2

    aget p2, v1, v3

    .line 326
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    div-float/2addr p2, p0

    aput p2, v1, v3

    .line 328
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p0

    .line 329
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result p1

    sub-int/2addr p2, p1

    aget p1, v1, v3

    int-to-float p0, p0

    .line 330
    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    int-to-float p1, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    aput p0, v1, v3

    return-object v1
.end method

.method public getPositionByChildView(Landroid/view/View;)I
    .locals 0

    const/4 p0, -0x1

    if-nez p1, :cond_0

    return p0

    .line 498
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->getViewAdapterPosition()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p1

    .line 500
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return p0
.end method

.method public getPositionByRawXY(II)I
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object p1

    .line 510
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-virtual {p2, v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p1

    .line 511
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByChildView(Landroid/view/View;)I

    move-result p1

    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->recyclerPos:I

    return p1
.end method

.method public isDrag()Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    return p0
.end method

.method public isLocationInsideRecyclerview(FF)Ljava/lang/Boolean;
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 337
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    const/4 p0, 0x0

    aget p0, v0, p0

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    aget p0, v0, p0

    int-to-float p0, p0

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_0

    .line 342
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 345
    :cond_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method public onTouch(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 151
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    .line 152
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawY:F

    .line 154
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v0

    .line 155
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x1

    aget v0, v0, v4

    invoke-virtual {v1, v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    .line 156
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getPositionByChildView(Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->recyclerPos:I

    .line 158
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawY:F

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isLocationInsideRecyclerview(FF)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return v4

    .line 162
    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    if-nez v0, :cond_1

    return v2

    .line 167
    :cond_1
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->floatViewHelper:Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    float-to-int v1, v1

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawY:F

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/DragFloatViewHelper;->updateView(II)V

    .line 168
    iget v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawX:F

    iget v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastTouchRawY:F

    invoke-direct {p0, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->moveIfNecessary(FF)Z

    .line 169
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->scrollRunnableStart()V

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v4, :cond_2

    .line 173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    .line 174
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 175
    :cond_2
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->stopDrag()V

    :cond_3
    return v4
.end method

.method public setOnItemDragListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    return-void
.end method

.method public startDrag(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z
    .locals 3
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 82
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragTitle:Ljava/lang/String;

    .line 84
    invoke-direct {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getDragItemBelong(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerPos:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 86
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->horizontalRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->findRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragItemBelongRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 90
    :cond_0
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 91
    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->getItemPosition()I

    move-result v1

    .line 92
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {v2, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->setItemViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    .line 93
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onItemSelected(Landroid/view/View;I)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p1, 0x1

    .line 97
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->isDrag:Z

    .line 99
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->initParams()V

    .line 100
    iput v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->lastItemPos:I

    .line 102
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->dragListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;

    iget v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->recyclerPos:I

    invoke-virtual {v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onDragStart(I)V

    const v1, 0x7f09018a

    .line 105
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 109
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 110
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v0, v2

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->itemViewHeight:I

    return p1
.end method
