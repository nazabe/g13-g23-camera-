.class Lcom/android/camera/ui/SelectorAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/SelectorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field itemLayout:Lcom/android/camera/ui/ItemLayout;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 26
    check-cast p1, Lcom/android/camera/ui/ItemLayout;

    iput-object p1, p0, Lcom/android/camera/ui/SelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/ItemLayout;

    return-void
.end method
