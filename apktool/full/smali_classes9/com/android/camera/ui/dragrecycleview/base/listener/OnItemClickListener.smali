.class public abstract Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;
.super Ljava/lang/Object;
.source "OnItemClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 17
    invoke-static {p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/ListenerUtil;->getViewHolderByItemView(Landroid/view/View;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 22
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/listener/OnItemClickListener;->onItemClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V

    return-void
.end method

.method public abstract onItemClick(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;)V
.end method
