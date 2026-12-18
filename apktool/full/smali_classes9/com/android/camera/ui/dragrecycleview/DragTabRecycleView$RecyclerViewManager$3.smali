.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;
.super Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;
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

.field final synthetic val$isBottom:Ljava/lang/Boolean;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;Ljava/lang/Boolean;)V
    .locals 0

    .line 596
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->val$isBottom:Ljava/lang/Boolean;

    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 3

    .line 612
    iget-object v0, p1, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->itemData:Ljava/lang/Object;

    check-cast v0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result v0

    const/16 v1, 0x33

    if-eq v0, v1, :cond_0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 615
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p1, p1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->val$isBottom:Ljava/lang/Boolean;

    invoke-interface {p1, v0, p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;->onClose(ILjava/lang/Boolean;)V

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    .line 617
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 618
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object v0

    if-eq v0, p1, :cond_1

    .line 619
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v1, v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 620
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const v0, 0x7f09035a

    .line 621
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 622
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$3;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const p0, 0x7f080097

    .line 623
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_1
    :goto_0
    return-void
.end method
