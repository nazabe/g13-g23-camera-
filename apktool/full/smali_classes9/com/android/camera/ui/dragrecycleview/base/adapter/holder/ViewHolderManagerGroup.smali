.class public abstract Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;
.super Ljava/lang/Object;
.source "ViewHolderManagerGroup.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private viewHolderManagers:[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;


# direct methods
.method public varargs constructor <init>([Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 15
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 18
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->viewHolderManagers:[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-void

    .line 16
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "viewHolderManagers can not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getViewHolderManager(Ljava/lang/Object;)Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;"
        }
    .end annotation

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->getViewHolderManagerIndex(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 37
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->viewHolderManagers:[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    if-gt p1, v0, :cond_0

    .line 40
    aget-object p0, p0, p1

    return-object p0

    .line 38
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ViewHolderManagerGroup\u4e2d\u7684getViewHolderManagerIndex\u65b9\u6cd5\u8fd4\u56de\u7684index\u5fc5\u987b\u5728\u6709\u6548\u8303\u56f4\u5185"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract getViewHolderManagerIndex(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method public getViewHolderManagerTag(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)Ljava/lang/String;
    .locals 0

    .line 50
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getViewHolderManagers()[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManagerGroup;->viewHolderManagers:[Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-object p0
.end method
