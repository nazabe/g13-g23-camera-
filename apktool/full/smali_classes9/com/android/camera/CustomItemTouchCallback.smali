.class public Lcom/android/camera/CustomItemTouchCallback;
.super Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
.source "CustomItemTouchCallback.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "CustomItemTouchCallback"


# instance fields
.field private NONE:I

.field private fixedPosition:[Ljava/lang/String;

.field private isDrag:Ljava/lang/Boolean;

.field private mContext:Landroid/content/Context;

.field private final mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

.field private mPaint:Landroid/graphics/Paint;

.field private mRect:Landroid/graphics/RectF;

.field private up:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/camera/ItemTouchStatus;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;-><init>()V

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/android/camera/CustomItemTouchCallback;->NONE:I

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    .line 36
    iput-object p1, p0, Lcom/android/camera/CustomItemTouchCallback;->mContext:Landroid/content/Context;

    .line 37
    iput-object p2, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    return-void
.end method

.method private reset()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 151
    invoke-interface {v0, v1}, Lcom/android/camera/ItemTouchStatus;->deleteState(Z)V

    .line 152
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {v0, v1}, Lcom/android/camera/ItemTouchStatus;->dragState(Z)V

    .line 154
    :cond_0
    iput-boolean v1, p0, Lcom/android/camera/CustomItemTouchCallback;->up:Z

    .line 155
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->isDrag:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 142
    invoke-direct {p0}, Lcom/android/camera/CustomItemTouchCallback;->reset()V

    .line 143
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public getAnimationDuration(Landroidx/recyclerview/widget/RecyclerView;IFF)J
    .locals 1
    .param p1    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lcom/android/camera/CustomItemTouchCallback;->up:Z

    .line 137
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->getAnimationDuration(Landroidx/recyclerview/widget/RecyclerView;IFF)J

    move-result-wide p0

    return-wide p0
.end method

.method public getMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    .locals 1

    .line 43
    iget-object p1, p0, Lcom/android/camera/CustomItemTouchCallback;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "CustomItemTouchCallback"

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string p0, "small tab mode cant drag and move!!!"

    .line 44
    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-static {v0, v0}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I

    move-result p0

    return p0

    .line 47
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CustomItemTouchCallback;->mContext:Landroid/content/Context;

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "intent mode cant drag and move!!!"

    .line 48
    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    invoke-static {v0, v0}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I

    move-result p0

    return p0

    :cond_1
    const/16 p0, 0xf

    .line 55
    invoke-static {p0, v0}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I

    move-result p0

    return p0
.end method

.method public onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
    .locals 7
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 83
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 84
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 87
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->isDrag:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0602c6

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    :goto_0
    iget-object v0, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 94
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/lit8 v4, v4, 0xa

    int-to-float v4, v4

    iput v4, v3, Landroid/graphics/RectF;->left:F

    .line 95
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v4

    add-int/lit8 v4, v4, -0xa

    int-to-float v4, v4

    iput v4, v3, Landroid/graphics/RectF;->right:F

    .line 96
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    add-int/lit8 v4, v4, 0x5

    int-to-float v4, v4

    iput v4, v3, Landroid/graphics/RectF;->top:F

    .line 97
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    int-to-float v0, v0

    iput v0, v3, Landroid/graphics/RectF;->bottom:F

    .line 98
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mRect:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x42480000    # 50.0f

    invoke-virtual {p1, v0, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 100
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    .line 101
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    if-eqz v3, :cond_7

    iget v3, p0, Lcom/android/camera/CustomItemTouchCallback;->NONE:I

    if-eq v0, v3, :cond_7

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    if-lt v0, v3, :cond_1

    goto/16 :goto_1

    .line 104
    :cond_1
    iget-object v3, p0, Lcom/android/camera/CustomItemTouchCallback;->fixedPosition:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v5, 0x7f090258

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v1

    .line 106
    iget-object v4, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {v4, v3}, Lcom/android/camera/ItemTouchStatus;->canDelete(Z)V

    .line 108
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    iget-object v6, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    .line 109
    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    sub-int/2addr v4, v6

    add-int/lit8 v4, v4, -0x2d

    int-to-float v4, v4

    cmpl-float v4, p5, v4

    const/4 v6, 0x4

    if-ltz v4, :cond_4

    if-eqz v3, :cond_2

    .line 113
    iget-object v2, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {v2, v1}, Lcom/android/camera/ItemTouchStatus;->deleteState(Z)V

    .line 115
    :cond_2
    iget-boolean v1, p0, Lcom/android/camera/CustomItemTouchCallback;->up:Z

    if-eqz v1, :cond_6

    .line 116
    iget-object p1, p0, Lcom/android/camera/CustomItemTouchCallback;->fixedPosition:[Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 117
    iget-object p1, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 118
    iget-object p1, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {p1, v0}, Lcom/android/camera/ItemTouchStatus;->onItemRemove(I)Z

    .line 120
    :cond_3
    invoke-direct {p0}, Lcom/android/camera/CustomItemTouchCallback;->reset()V

    return-void

    .line 124
    :cond_4
    iget-object v0, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v6, v0, :cond_5

    .line 125
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {v0, v2}, Lcom/android/camera/ItemTouchStatus;->dragState(Z)V

    :cond_5
    if-eqz v3, :cond_6

    .line 128
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-interface {v0, v2}, Lcom/android/camera/ItemTouchStatus;->deleteState(Z)V

    .line 131
    :cond_6
    invoke-super/range {p0 .. p7}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V

    :cond_7
    :goto_1
    return-void
.end method

.method public onMove(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-interface {p0, p1, p2}, Lcom/android/camera/ItemTouchStatus;->onItemMove(II)Z

    move-result p0

    return p0
.end method

.method public onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->isDrag:Ljava/lang/Boolean;

    if-eqz p2, :cond_0

    const/4 v0, 0x2

    if-ne v0, p2, :cond_0

    .line 74
    iget-object v0, p0, Lcom/android/camera/CustomItemTouchCallback;->mItemTouchStatus:Lcom/android/camera/ItemTouchStatus;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 75
    invoke-interface {v0, v1}, Lcom/android/camera/ItemTouchStatus;->dragState(Z)V

    .line 78
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    return-void
.end method

.method public onSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 0
    return-void
.end method

.method public setFixedPosition([Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/android/camera/CustomItemTouchCallback;->fixedPosition:[Ljava/lang/String;

    return-void
.end method
