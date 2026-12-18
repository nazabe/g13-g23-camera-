.class public Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
.super Ljava/lang/Object;
.source "ViewHolderParams.java"


# instance fields
.field private clickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

.field private itemCount:I

.field private listViewScrollState:I

.field private longClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClickListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->clickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 46
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->itemCount:I

    return p0
.end method

.method public getListViewScrollState()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->listViewScrollState:I

    return p0
.end method

.method public getLongClickListener()Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->longClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

    return-object p0
.end method

.method public setClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->clickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;

    return-object p0
.end method

.method public setItemCount(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
    .locals 0

    .line 28
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->itemCount:I

    return-object p0
.end method

.method public setListViewScrollState(I)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
    .locals 0

    .line 33
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->listViewScrollState:I

    return-object p0
.end method

.method public setLongClickListener(Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderParams;->longClickListener:Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;

    return-object p0
.end method
