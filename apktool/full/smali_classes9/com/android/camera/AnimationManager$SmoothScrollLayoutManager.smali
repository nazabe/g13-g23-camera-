.class Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SmoothScrollLayoutManager"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager;Landroid/content/Context;)V
    .locals 0

    .line 2258
    iput-object p1, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->this$0:Lcom/android/camera/AnimationManager;

    .line 2259
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/camera/AnimationManager;Landroid/content/Context;I)V
    .locals 0

    .line 2262
    iput-object p1, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->this$0:Lcom/android/camera/AnimationManager;

    const/4 p1, 0x0

    .line 2263
    invoke-direct {p0, p2, p3, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    return-void
.end method


# virtual methods
.method public getWidthMode()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 2282
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 4

    .line 2287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onLayoutCompleted mFirstLocated is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->this$0:Lcom/android/camera/AnimationManager;

    iget-boolean v1, v1, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_AnimationManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2288
    iget-object v0, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;->this$0:Lcom/android/camera/AnimationManager;

    iget-boolean v1, v0, Lcom/android/camera/AnimationManager;->mFirstLocated:Z

    if-nez v1, :cond_0

    .line 2289
    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1100(Lcom/android/camera/AnimationManager;)Lcom/android/camera/AnimationManager$MyHandler;

    move-result-object v0

    const/4 v1, 0x2

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2291
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V

    return-void
.end method

.method public smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
    .locals 0

    .line 2269
    new-instance p2, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager$1;

    .line 2270
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager$1;-><init>(Lcom/android/camera/AnimationManager$SmoothScrollLayoutManager;Landroid/content/Context;)V

    .line 2276
    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->setTargetPosition(I)V

    .line 2277
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V

    return-void
.end method
