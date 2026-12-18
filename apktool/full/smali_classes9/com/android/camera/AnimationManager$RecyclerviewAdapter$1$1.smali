.class Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

.field final synthetic val$deltaX:I

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2067
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->this$2:Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->val$v:Landroid/view/View;

    iput p3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->val$deltaX:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2069
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->this$2:Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->val$v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/camera/AnimationManager;->access$1202(Lcom/android/camera/AnimationManager;I)I

    .line 2070
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->this$2:Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1300(Lcom/android/camera/AnimationManager;)Lcom/android/camera/ui/ModeTabRecyclerView;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->val$deltaX:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 2071
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1$1;->this$2:Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$1600(Lcom/android/camera/AnimationManager;)V

    return-void
.end method
