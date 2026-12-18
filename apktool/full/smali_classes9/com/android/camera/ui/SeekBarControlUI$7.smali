.class Lcom/android/camera/ui/SeekBarControlUI$7;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->loadView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SeekBarControlUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$7;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 266
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$7;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object v0, p1, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->lightEffectSelectorAdapter:Lcom/android/camera/ui/LightEffectSelectorAdapter;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 267
    iget-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$7;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-object p1, p1, Lcom/android/camera/ui/SeekBarControlUI;->selectorRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v0, 0x17

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 268
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$7;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSelector:Z

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    .line 269
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->hideWithAnim(I)V

    goto :goto_0

    .line 271
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->showWithAnim(I)V

    :goto_0
    return-void
.end method
