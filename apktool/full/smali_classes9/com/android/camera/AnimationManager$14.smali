.class Lcom/android/camera/AnimationManager$14;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->createModeTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;)V
    .locals 0

    .line 1667
    iput-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 1670
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$1300(Lcom/android/camera/AnimationManager;)Lcom/android/camera/ui/ModeTabRecyclerView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_5

    .line 1671
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1673
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p1}, Lcom/android/camera/AnimationManager;->getSmallTabMode()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1674
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1675
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tagId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",mCurrentTagId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "CAM_AnimationManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1676
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result p2

    if-ne p1, p2, :cond_1

    return-void

    .line 1677
    :cond_1
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, v0}, Lcom/android/camera/AnimationManager;->setSmallTabMode(Ljava/lang/Boolean;)V

    .line 1678
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p2}, Lcom/android/camera/AnimationManager;->reCreateModeTab()V

    .line 1679
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p2, v0}, Lcom/android/camera/AnimationManager;->setFirstLocated(Ljava/lang/Boolean;)V

    .line 1680
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p2}, Lcom/android/camera/AnimationManager;->onLayout()V

    const/16 p2, 0x33

    if-ne p1, p2, :cond_2

    .line 1682
    iget-object p0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->showMoreTabDragView()V

    goto :goto_0

    .line 1684
    :cond_2
    iget-object p0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    goto :goto_0

    .line 1687
    :cond_3
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/camera/AnimationManager;->access$1500(Lcom/android/camera/AnimationManager;Landroid/view/View;)I

    move-result p1

    .line 1688
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result p2

    iget-object v0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne p2, v0, :cond_4

    if-gt p1, v1, :cond_4

    const/4 p2, -0x1

    if-lt p1, p2, :cond_4

    return-void

    .line 1691
    :cond_4
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    iput-boolean v1, p2, Lcom/android/camera/CameraActivity;->mSwitchingMode:Z

    .line 1692
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p2

    new-instance v0, Lcom/android/camera/AnimationManager$14$1;

    invoke-direct {v0, p0, p1}, Lcom/android/camera/AnimationManager$14$1;-><init>(Lcom/android/camera/AnimationManager$14;I)V

    invoke-virtual {p2, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1699
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/camera/CameraActivity;->onModuleSelected(I)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    .line 1707
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    iget-boolean p3, p2, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    if-nez p3, :cond_0

    return-void

    .line 1708
    :cond_0
    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1700(Lcom/android/camera/AnimationManager;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object p3, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p3}, Lcom/android/camera/AnimationManager;->access$1700(Lcom/android/camera/AnimationManager;)Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->y:I

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1709
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p2

    if-eq p1, p2, :cond_1

    .line 1710
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1711
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p3}, Lcom/android/camera/AnimationManager;->access$1800(Lcom/android/camera/AnimationManager;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1712
    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p2, p1}, Lcom/android/camera/AnimationManager;->access$1402(Lcom/android/camera/AnimationManager;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 1714
    iget-object p1, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$1900(Lcom/android/camera/AnimationManager;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1715
    iget-object p0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x7f080097

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_1
    return-void
.end method
