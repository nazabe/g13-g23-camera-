.class public Lcom/android/camera/motosetting/adapter/HeaderHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HeaderHolder.java"


# instance fields
.field public openView:Landroid/widget/ImageView;

.field public sectionPosition:I

.field public tag:Z

.field public titleDescView:Landroid/widget/TextView;

.field public titleIconView:Landroid/widget/ImageView;

.field public titleLayout:Landroid/widget/RelativeLayout;

.field public titleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 40
    invoke-direct {p0}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->initView()V

    .line 41
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "create view w x h = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " x "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HeaderHolder"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private initView()V
    .locals 2

    .line 45
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f09039e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleView:Landroid/widget/TextView;

    .line 46
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f090398

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->openView:Landroid/widget/ImageView;

    .line 47
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    .line 48
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f09017d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    .line 49
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const v1, 0x7f0902c7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleLayout:Landroid/widget/RelativeLayout;

    return-void
.end method


# virtual methods
.method public getSectionPosition()I
    .locals 0

    .line 23
    iget p0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->sectionPosition:I

    return p0
.end method

.method public getTag()Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->tag:Z

    return p0
.end method

.method public setSectionPosition(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->sectionPosition:I

    return-void
.end method

.method public setTag(Z)V
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->tag:Z

    return-void
.end method
