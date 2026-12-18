.class Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BeautySelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/BeautySelectorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field itemLayout:Lcom/android/camera/ui/BeautyItemLayout;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 30
    check-cast p1, Lcom/android/camera/ui/BeautyItemLayout;

    iput-object p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/BeautyItemLayout;

    return-void
.end method
