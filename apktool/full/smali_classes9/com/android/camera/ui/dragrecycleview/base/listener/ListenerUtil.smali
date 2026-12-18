.class public Lcom/android/camera/ui/dragrecycleview/base/listener/ListenerUtil;
.super Ljava/lang/Object;
.source "ListenerUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getViewHolderByItemView(Landroid/view/View;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;
    .locals 1

    const/16 v0, -0x79

    .line 20
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 21
    instance-of v0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    if-nez v0, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    check-cast p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;

    return-object p0

    :cond_1
    :goto_0
    const-string p0, "BaseViewHolder"

    const-string v0, "\u6ca1\u6709\u901a\u8fc7item view\u7684tag\u6ca1\u83b7\u53d6\u5230ViewHolder"

    .line 22
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
