.class public Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;
.super Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;
.source "TextDragBean.java"

# interfaces
.implements Lcom/android/camera/ui/dragrecycleview/base/item/ItemDrag;


# instance fields
.field private isCanChangeRecycler:Z

.field private isCanDrag:Z

.field private isCanMove:Z

.field private isShowThumb:Z

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    const/4 v0, 0x1

    .line 12
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    .line 13
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    .line 14
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    .line 15
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isShowThumb:Z

    .line 18
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    .line 14
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    .line 15
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isShowThumb:Z

    .line 22
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    .line 23
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZZ)V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    .line 15
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isShowThumb:Z

    .line 27
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    .line 28
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    .line 29
    iput-boolean p3, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZZZ)V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isShowThumb:Z

    .line 33
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    .line 34
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    .line 35
    iput-boolean p3, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    .line 36
    iput-boolean p4, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZZZZ)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    .line 41
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isShowThumb:Z

    .line 42
    iput-boolean p3, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    .line 43
    iput-boolean p4, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    .line 44
    iput-boolean p5, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    return-object p0
.end method

.method public isCanChangeRecycler()Z
    .locals 0

    .line 71
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    return p0
.end method

.method public isCanDrag()Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    return p0
.end method

.method public isCanMove()Z
    .locals 0

    .line 62
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    return p0
.end method

.method public setCanChangeRecycler(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanChangeRecycler:Z

    return-void
.end method

.method public setCanDrag(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanDrag:Z

    return-void
.end method

.method public setCanMove(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->isCanMove:Z

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;->text:Ljava/lang/String;

    return-object p0
.end method
