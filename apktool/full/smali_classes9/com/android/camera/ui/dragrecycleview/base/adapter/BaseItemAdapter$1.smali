.class Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "BaseItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field holderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

.field final synthetic this$0:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

.field final synthetic val$gridManager:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;Landroidx/recyclerview/widget/GridLayoutManager;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->val$gridManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 2

    .line 418
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->access$000(Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;)Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->this$0:Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;

    invoke-virtual {v1, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter;->getItemViewType(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/type/ItemTypeManager;->getViewHolderManager(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->holderManager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    .line 419
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/BaseItemAdapter$1;->val$gridManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getSpanSize(I)I

    move-result p0

    return p0
.end method
