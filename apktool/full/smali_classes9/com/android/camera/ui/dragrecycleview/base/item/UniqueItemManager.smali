.class public Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;
.super Ljava/lang/Object;
.source "UniqueItemManager.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/base/item/ItemManager;


# instance fields
.field private manager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager<",
            "+",
            "Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;",
            "+",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager<",
            "+",
            "Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;",
            "+",
            "Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/BaseViewHolder;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;->manager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-void
.end method


# virtual methods
.method public getItemTypeName()Ljava/lang/String;
    .locals 0

    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getViewHolderManager()Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/UniqueItemManager;->manager:Lcom/android/camera/ui/dragrecycleview/base/adapter/holder/ViewHolderManager;

    return-object p0
.end method
