.class Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;
.super Ljava/lang/Object;
.source "ItemDragHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 400
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$000(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$100(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v2

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$200(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v0

    .line 401
    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$300(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v3}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$100(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v3

    iget-object v4, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v4}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$200(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->getInsideLocation(Landroidx/recyclerview/widget/RecyclerView;FF)[F

    move-result-object v1

    .line 402
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$000(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v3

    const/4 v4, 0x0

    aget v5, v0, v4

    float-to-int v5, v5

    const/4 v6, 0x1

    aget v0, v0, v6

    float-to-int v0, v0

    invoke-static {v2, v3, v5, v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$400(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;Landroidx/recyclerview/widget/RecyclerView;II)Z

    move-result v0

    .line 403
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$300(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v3

    aget v4, v1, v4

    float-to-int v4, v4

    aget v1, v1, v6

    float-to-int v1, v1

    invoke-static {v2, v3, v4, v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$400(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;Landroidx/recyclerview/widget/RecyclerView;II)Z

    move-result v1

    .line 404
    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$500(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v0, :cond_0

    if-eqz v1, :cond_1

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$100(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v1

    iget-object v2, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$200(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)F

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$600(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;FF)Z

    .line 407
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$300(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v1}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$700(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 408
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;->access$300(Lcom/android/camera/ui/dragrecycleview/base/helper/ItemDragHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-static {v0, p0}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
