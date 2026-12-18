.class Lcom/android/camera/BabySnapAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BabySnapAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/BabySnapAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field babyImage:Landroid/widget/ImageView;

.field babyText:Landroid/widget/TextView;

.field private mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/android/camera/BabySnapAdapter$OnItemClickListener;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 36
    iput-object p2, p0, Lcom/android/camera/BabySnapAdapter$ViewHolder;->mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;

    .line 37
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0901a0

    .line 38
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/android/camera/BabySnapAdapter$ViewHolder;->babyImage:Landroid/widget/ImageView;

    const p2, 0x7f09038e

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/camera/BabySnapAdapter$ViewHolder;->babyText:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/android/camera/BabySnapAdapter$ViewHolder;->mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getPosition()I

    move-result p0

    invoke-interface {v0, p1, p0}, Lcom/android/camera/BabySnapAdapter$OnItemClickListener;->onItemClick(Landroid/view/View;I)V

    return-void
.end method
