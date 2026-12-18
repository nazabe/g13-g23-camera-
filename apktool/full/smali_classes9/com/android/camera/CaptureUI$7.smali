.class Lcom/android/camera/CaptureUI$7;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->findView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose(ILjava/lang/Boolean;)V
    .locals 2

    .line 627
    iget-object v0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 628
    iget-object v0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mMoreTabDragView:Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    .line 629
    iget-object v0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mMoreTabFloatingButtonsGroup:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 630
    iget-object v0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->showUIControlForMoreTabDragView(Ljava/lang/Boolean;)V

    .line 631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DragRecycle onClose   tabId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_CaptureUI"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 633
    iget-object p0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    goto :goto_0

    .line 635
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$7;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :goto_0
    return-void
.end method
