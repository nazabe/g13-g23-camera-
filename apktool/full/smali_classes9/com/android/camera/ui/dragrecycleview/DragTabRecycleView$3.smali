.class Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragTabRecycleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->doubleTapToggleScale()V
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

    .line 385
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$3;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$3;->this$0:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-static {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->access$1000(Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;)Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/base/helper/ViewScaleHelper;->toggleScaleModel()V

    .line 389
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
