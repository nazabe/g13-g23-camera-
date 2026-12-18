.class public Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
.source "HeadFootHolderManager.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager<",
        "TT;",
        "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private itemView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;->itemView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected getItemLayoutId()I
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected getItemView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;->itemView:Landroid/view/View;

    if-eqz v0, :cond_0

    return-object v0

    .line 35
    :cond_0
    invoke-super {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getItemView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public isFullSpan()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            "TT;)V"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 26
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/HeadFootHolderManager;->getItemView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method
