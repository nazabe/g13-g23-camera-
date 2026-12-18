.class public Lcom/android/camera/BabySnapAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BabySnapAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/BabySnapAdapter$OnItemClickListener;,
        Lcom/android/camera/BabySnapAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/BabySnapAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field protected mBabySnapBeans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/camera/BabySnapBean;",
            ">;"
        }
    .end annotation
.end field

.field private mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/camera/BabySnapBean;",
            ">;)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/camera/BabySnapAdapter;->mBabySnapBeans:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/camera/BabySnapAdapter;->mBabySnapBeans:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 19
    check-cast p1, Lcom/android/camera/BabySnapAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/BabySnapAdapter;->onBindViewHolder(Lcom/android/camera/BabySnapAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/BabySnapAdapter$ViewHolder;I)V
    .locals 1

    .line 66
    iget-object p0, p0, Lcom/android/camera/BabySnapAdapter;->mBabySnapBeans:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/BabySnapBean;

    .line 67
    iget-object p2, p1, Lcom/android/camera/BabySnapAdapter$ViewHolder;->babyImage:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/camera/BabySnapBean;->getDrawID()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 68
    iget-object p1, p1, Lcom/android/camera/BabySnapAdapter$ViewHolder;->babyText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/camera/BabySnapBean;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/BabySnapAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/BabySnapAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/BabySnapAdapter$ViewHolder;
    .locals 4

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    check-cast p2, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070074

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 53
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0022

    const/4 v2, 0x0

    .line 54
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 55
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 57
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/camera/BabySnapAdapter;->getItemCount()I

    move-result v2

    div-int/2addr p1, v2

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 58
    iput p2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 59
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance p1, Lcom/android/camera/BabySnapAdapter$ViewHolder;

    iget-object p0, p0, Lcom/android/camera/BabySnapAdapter;->mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;

    invoke-direct {p1, v0, p0}, Lcom/android/camera/BabySnapAdapter$ViewHolder;-><init>(Landroid/view/View;Lcom/android/camera/BabySnapAdapter$OnItemClickListener;)V

    return-object p1
.end method

.method public setOnItemClickListener(Lcom/android/camera/BabySnapAdapter$OnItemClickListener;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/android/camera/BabySnapAdapter;->mClickListener:Lcom/android/camera/BabySnapAdapter$OnItemClickListener;

    return-void
.end method
