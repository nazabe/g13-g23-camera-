.class Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "FilterSelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/FilterSelectorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field public imageView:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/android/camera/ui/FilterSelectorAdapter;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/FilterSelectorAdapter;Landroid/view/View;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->this$0:Lcom/android/camera/ui/FilterSelectorAdapter;

    .line 172
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f09018d

    .line 173
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/android/camera/ui/FilterSelectorAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    return-void
.end method
