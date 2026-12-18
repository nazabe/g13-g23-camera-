.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;
.super Ljava/lang/Object;
.source "DragTabRecycleView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->showReloadDialog()V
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

    .line 775
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 778
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$2100(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)V

    .line 780
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getDefaultSorted()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->saveSortedStr(Ljava/lang/String;)V

    .line 781
    iget-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    .line 782
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$5;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1300(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Landroid/widget/ImageButton;

    move-result-object p0

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method
