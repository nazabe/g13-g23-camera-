.class public Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager$RecyclerviewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field private text:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter;Landroid/view/View;)V
    .locals 0

    .line 2231
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->this$1:Lcom/android/camera/AnimationManager$RecyclerviewAdapter;

    .line 2232
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f090258

    .line 2233
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->text:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 2229
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->text:Landroid/widget/TextView;

    return-object p0
.end method
