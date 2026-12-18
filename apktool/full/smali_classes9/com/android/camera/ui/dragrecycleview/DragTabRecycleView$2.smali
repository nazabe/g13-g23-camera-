.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;
.super Ljava/lang/Object;
.source "DragTabRecycleView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 333
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    const v1, 0x7f09019c

    .line 335
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 336
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    .line 337
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    .line 339
    invoke-virtual {v1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getDataList()Ljava/util/List;

    move-result-object v1

    .line 340
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {v3, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->getMoreTabPosition(Ljava/util/List;)I

    move-result v1

    .line 341
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "scrollToMoreTab moreTabPosition ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DragTabRecycleView"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f120268

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 345
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v4}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$400(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 346
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_0
    if-lez v1, :cond_1

    .line 350
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$600(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;

    new-instance v4, Landroidx/recyclerview/widget/RecyclerView$State;

    invoke-direct {v4}, Landroidx/recyclerview/widget/RecyclerView$State;-><init>()V

    iget-object v5, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    .line 351
    invoke-static {v5}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$500(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v5

    .line 350
    invoke-virtual {v3, v0, v4, v5, v1}, Lcom/android/camera/ui/dragrecycleview/layoutmanager/CenterLayoutManager;->smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;II)V

    .line 352
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v3, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$502(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;I)I

    .line 355
    :cond_1
    instance-of v3, v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v3, :cond_2

    .line 356
    check-cast v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v2

    .line 357
    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$702(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;

    .line 358
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 360
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$802(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/view/View;)Landroid/view/View;

    .line 361
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$700(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f09035a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$202(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 362
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$900(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 363
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$2;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$200(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/TextView;

    move-result-object p0

    const v0, 0x7f080097

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_2
    return-void
.end method
