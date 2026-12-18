.class public abstract Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;
.super Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
.source "BaseViewHolderManager.java"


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


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onBindViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            "TT;)V"
        }
    .end annotation
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 18
    new-instance v0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;->getItemView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;-><init>(Landroid/view/View;)V

    .line 19
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolderManager;->onCreateViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    return-object v0
.end method

.method protected onCreateViewHolder(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
    .locals 0
    .param p1    # Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method
