.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$1;
.super Ljava/lang/Object;
.source "DragTabRecycleView.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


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

    .line 561
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$1;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    const p1, 0x7f09019e

    .line 564
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/camera/ui/RotateAnimLayout;

    if-eqz p1, :cond_0

    .line 566
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager$1;->this$1:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;

    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$RecyclerViewManager;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getLastRawOrientation()I

    move-result p0

    rsub-int p0, p0, 0x168

    .line 567
    rem-int/lit16 p0, p0, 0x168

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/android/camera/ui/RotateAnimLayout;->setOrientation(IZ)V

    :cond_0
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 0
    return-void
.end method
