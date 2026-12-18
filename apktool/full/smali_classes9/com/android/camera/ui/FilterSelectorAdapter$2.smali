.class Lcom/android/camera/ui/FilterSelectorAdapter$2;
.super Ljava/lang/Object;
.source "FilterSelectorAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilterSelectorAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilterSelectorAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilterSelectorAdapter;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter$2;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 145
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 147
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter$2;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-static {p0}, Lcom/android/camera/ui/FilterSelectorAdapter;->access$100(Lcom/android/camera/ui/FilterSelectorAdapter;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 149
    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter$2;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-static {p0}, Lcom/android/camera/ui/FilterSelectorAdapter;->access$100(Lcom/android/camera/ui/FilterSelectorAdapter;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    :goto_0
    return p2
.end method
