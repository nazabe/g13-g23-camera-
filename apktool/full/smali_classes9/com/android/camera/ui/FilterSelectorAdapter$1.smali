.class Lcom/android/camera/ui/FilterSelectorAdapter$1;
.super Ljava/lang/Object;
.source "FilterSelectorAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilterSelectorAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter$1;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    iput p2, p0, Lcom/android/camera/ui/FilterSelectorAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 138
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter$1;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorAdapter;->access$000(Lcom/android/camera/ui/FilterSelectorAdapter;)Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;

    move-result-object p1

    iget p0, p0, Lcom/android/camera/ui/FilterSelectorAdapter$1;->val$position:I

    invoke-interface {p1, p0}, Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;->onItemClick(I)V

    return-void
.end method
