.class Lcom/android/camera/AnimationManager$14$1;
.super Ljava/lang/Object;
.source "AnimationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager$14;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/AnimationManager$14;

.field final synthetic val$deltaX:I


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager$14;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1692
    iput-object p1, p0, Lcom/android/camera/AnimationManager$14$1;->this$1:Lcom/android/camera/AnimationManager$14;

    iput p2, p0, Lcom/android/camera/AnimationManager$14$1;->val$deltaX:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1694
    iget-object v0, p0, Lcom/android/camera/AnimationManager$14$1;->this$1:Lcom/android/camera/AnimationManager$14;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1300(Lcom/android/camera/AnimationManager;)Lcom/android/camera/ui/ModeTabRecyclerView;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/AnimationManager$14$1;->val$deltaX:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    .line 1695
    iget-object v0, p0, Lcom/android/camera/AnimationManager$14$1;->this$1:Lcom/android/camera/AnimationManager$14;

    iget-object v0, v0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$1400(Lcom/android/camera/AnimationManager;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/camera/AnimationManager;->access$1202(Lcom/android/camera/AnimationManager;I)I

    .line 1696
    iget-object p0, p0, Lcom/android/camera/AnimationManager$14$1;->this$1:Lcom/android/camera/AnimationManager$14;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$14;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$1600(Lcom/android/camera/AnimationManager;)V

    return-void
.end method
