.class Lcom/android/camera/AnimationManager$15;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->checkModeTab(I)V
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

    .line 2379
    iput-object p1, p0, Lcom/android/camera/AnimationManager$15;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2382
    iget-object v0, p0, Lcom/android/camera/AnimationManager$15;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1300(Lcom/android/camera/AnimationManager;)Lcom/android/camera/ui/ModeTabRecyclerView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/AnimationManager$15;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/android/camera/AnimationManager$15;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$2200(Lcom/android/camera/AnimationManager;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-static {v1, v2}, Lcom/android/camera/AnimationManager;->access$1500(Lcom/android/camera/AnimationManager;Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 2383
    iget-object p0, p0, Lcom/android/camera/AnimationManager$15;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$1600(Lcom/android/camera/AnimationManager;)V

    return-void
.end method
