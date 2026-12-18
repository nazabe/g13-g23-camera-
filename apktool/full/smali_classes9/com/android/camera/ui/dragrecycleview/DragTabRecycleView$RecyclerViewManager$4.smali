.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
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

    .line 631
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 634
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_4

    .line 635
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 637
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-gt p2, v0, :cond_1

    if-ge p2, v1, :cond_2

    .line 638
    :cond_1
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_3

    :cond_2
    return-void

    .line 641
    :cond_3
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$800(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p2

    check-cast p2, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    if-eqz p2, :cond_4

    .line 643
    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;->itemData:Ljava/lang/Object;

    check-cast p2, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;

    invoke-virtual {p2}, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->getTabModeId()I

    move-result p2

    if-eq p2, v1, :cond_4

    const/16 v0, 0x33

    if-eq p2, v0, :cond_4

    .line 646
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p2, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;->onClose(ILjava/lang/Boolean;)V

    .line 650
    :cond_4
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_5

    .line 652
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$2000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$2000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    .line 654
    :cond_5
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_6

    .line 655
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    add-int/lit8 p2, p2, -0xf

    int-to-float p2, p2

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    :cond_6
    if-eqz p2, :cond_9

    .line 657
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    if-eq p2, v0, :cond_9

    .line 658
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 659
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v1, v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 660
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 662
    :cond_7
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    const v1, 0x7f09035a

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$202(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 663
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0, p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$802(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;

    .line 665
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_8

    .line 667
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v1, v1, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 668
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f080097

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 671
    :cond_8
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;I)I

    :cond_9
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    .line 678
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->y:I

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_0

    .line 680
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$2000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$2000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->y:I

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    .line 682
    :cond_0
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/TextView;->getTextSize()F

    move-result p3

    float-to-int p3, p3

    const/16 v0, 0x1e

    if-ne p3, v0, :cond_1

    .line 683
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    add-int/lit8 p2, p2, -0xf

    int-to-float p2, p2

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->y:I

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p2

    :cond_1
    const/4 p1, 0x0

    if-eqz p2, :cond_3

    .line 685
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    if-eq p2, p3, :cond_3

    .line 686
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 687
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object v0, v0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 688
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 690
    :cond_2
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    const v0, 0x7f09035a

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$202(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 691
    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3, p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$802(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;

    .line 693
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isDraging:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_3

    .line 695
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p2

    const p3, 0x7f080097

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 700
    :cond_3
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p2

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getIsFirstClick()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    .line 701
    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    iget-object p3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p3, p3, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f120268

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 702
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p2

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 703
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p2

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/CaptureUI;->getMoreTabFloatingButtonsGroup()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 704
    iget-object p2, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p2, p2, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p2

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2, p1}, Lcom/android/camera/CameraActivity;->setModeSwipeNavVisible(Z)V

    .line 705
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$4;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->setIsFirstClick(Z)V

    :cond_4
    return-void
.end method
