.class public abstract Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;
.super Ljava/lang/Object;
.source "OnItemLongClickListener.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract onItemLongClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 17
    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/ListenerUtil;->getViewHolderByItemView(Landroid/view/View;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 22
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemLongClickListener;->onItemLongClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)Z

    move-result p0

    return p0
.end method
