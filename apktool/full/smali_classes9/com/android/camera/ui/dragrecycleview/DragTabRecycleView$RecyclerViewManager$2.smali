.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;
.super Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;
.source "DragTabRecycleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->onCreateViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;)V
    .locals 0

    .line 582
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method protected onItemLongClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z
    .locals 4

    .line 585
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1402(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;J)J

    .line 586
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v2, v2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1500(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const-string p0, "DragTabRecycleView"

    const-string p1, "onItemLongClick return..."

    .line 587
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 590
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;J)J

    .line 591
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$2;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1600(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->startDrag(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z

    move-result p0

    return p0
.end method
