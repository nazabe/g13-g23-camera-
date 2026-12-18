.class Lcom/android/camera/ui/FilterSelectorView$2;
.super Ljava/lang/Object;
.source "FilterSelectorView.java"

# interfaces
.implements Lcom/android/camera/ui/FilterSelectorAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilterSelectorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilterSelectorView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilterSelectorView;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(I)V
    .locals 5

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    .line 94
    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v1}, Lcom/android/camera/ui/FilterSelectorView;->access$100(Lcom/android/camera/ui/FilterSelectorView;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-ge p1, v1, :cond_0

    .line 95
    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v1}, Lcom/android/camera/ui/FilterSelectorView;->access$400(Lcom/android/camera/ui/FilterSelectorView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v2}, Lcom/android/camera/ui/FilterSelectorView;->access$200(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v3}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v3

    sub-int v3, p1, v3

    mul-int/2addr v2, v3

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V

    .line 96
    iget-object v1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v1, p1}, Lcom/android/camera/ui/FilterSelectorView;->access$302(Lcom/android/camera/ui/FilterSelectorView;I)I

    .line 97
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1, v0}, Lcom/android/camera/ui/FilterSelectorView;->access$502(Lcom/android/camera/ui/FilterSelectorView;Z)Z

    .line 98
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$600(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v0}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/camera/ui/FilterSelectorAdapter;->setSelected(I)V

    .line 99
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$700(Lcom/android/camera/ui/FilterSelectorView;)Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v0}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-interface {p1, v0}, Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;->onSelect(I)V

    .line 100
    iget-object p1, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p1}, Lcom/android/camera/ui/FilterSelectorView;->access$800(Lcom/android/camera/ui/FilterSelectorView;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {v0}, Lcom/android/camera/ui/FilterSelectorView;->access$100(Lcom/android/camera/ui/FilterSelectorView;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorView$2;->this$0:Lcom/android/camera/ui/FilterSelectorView;

    invoke-static {p0}, Lcom/android/camera/ui/FilterSelectorView;->access$300(Lcom/android/camera/ui/FilterSelectorView;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object p0, p0, Lcom/android/camera/ui/FilterSelectorItem;->filterName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
