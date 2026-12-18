.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;
.super Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;
.source "DragTabRecycleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OnBaseDragListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V
    .locals 0

    .line 473
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;-><init>()V

    return-void
.end method


# virtual methods
.method public getScale()F
    .locals 1

    .line 477
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->isInScaleMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->getScale()F

    move-result p0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->getScale()F

    move-result p0

    :goto_0
    return p0
.end method

.method public onDragFinish(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 7

    .line 482
    invoke-super {p0, p1, p2, p3}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onDragFinish(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 483
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 484
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItemCount()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gt v0, p3, :cond_3

    move v5, v3

    :goto_0
    if-ge v5, v0, :cond_6

    .line 488
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    check-cast v6, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v6}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    if-eqz p2, :cond_1

    if-ne p2, v4, :cond_0

    goto :goto_1

    :cond_0
    if-ne p2, v2, :cond_2

    .line 492
    invoke-virtual {v6, v3}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->setShow(Z)V

    goto :goto_2

    .line 490
    :cond_1
    :goto_1
    invoke-virtual {v6, v4}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->setShow(Z)V

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 497
    :cond_3
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    if-eqz p2, :cond_5

    if-ne p2, v4, :cond_4

    goto :goto_3

    :cond_4
    if-ne p2, v2, :cond_6

    .line 501
    invoke-virtual {v0, v3}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->setShow(Z)V

    goto :goto_4

    .line 499
    :cond_5
    :goto_3
    invoke-virtual {v0, v4}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->setShow(Z)V

    .line 505
    :cond_6
    :goto_4
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    .line 506
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    .line 510
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 511
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/ImageButton;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_5

    .line 513
    :cond_7
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/ImageButton;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    :goto_5
    if-ne p2, v2, :cond_8

    .line 517
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1, p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;I)I

    .line 519
    :cond_8
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    .line 520
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    return-void
.end method

.method public onDragStart(I)V
    .locals 1

    .line 525
    invoke-super {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemDragListener;->onDragStart(I)V

    .line 526
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 527
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnBaseDragListener;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    return-void
.end method
