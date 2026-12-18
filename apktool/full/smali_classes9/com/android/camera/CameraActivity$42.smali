.class Lcom/android/camera/CameraActivity$42;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->closeMoreTabDragView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 4947
    iput-object p1, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4950
    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 4952
    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 4953
    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    .line 4954
    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CaptureUI;->getMoreTabFloatingButtonsGroup()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 4955
    iget-object v0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/camera/CameraActivity;->showUIControlForMoreTabDragView(Ljava/lang/Boolean;)V

    .line 4956
    iget-object p0, p0, Lcom/android/camera/CameraActivity$42;->this$0:Lcom/android/camera/CameraActivity;

    iget-object p0, p0, Lcom/android/camera/CameraActivity;->mAnimationManager:Lcom/android/camera/AnimationManager;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    :cond_0
    return-void
.end method
