.class public Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;
.super Ljava/lang/Object;
.source "BaseItemData.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/base/item/ItemData;


# instance fields
.field protected visibility:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;->visibility:I

    return-void
.end method


# virtual methods
.method public getVisibility()I
    .locals 0

    .line 18
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;->visibility:I

    return p0
.end method

.method public setVisibility(I)V
    .locals 0

    .line 13
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;->visibility:I

    return-void
.end method
