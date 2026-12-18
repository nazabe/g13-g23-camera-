.class public Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;
.super Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;
.source "ImageTextDragBean.java"


# instance fields
.field private image:I

.field private isShow:Z

.field private tabModeId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IZZZZ)V
    .locals 0

    .line 63
    invoke-direct {p0, p2, p5, p6, p7}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;ZZZ)V

    .line 64
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->tabModeId:I

    .line 65
    iput p3, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    .line 66
    iput-boolean p4, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->isShow:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;)V

    .line 38
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p3}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;Z)V

    .line 43
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZZ)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p3, p4}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;ZZ)V

    .line 48
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZZZ)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p3, p4, p5}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;ZZZ)V

    .line 53
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZZZZ)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p4, p5, p6}, Lcom/android/camera/ui/dragrecycleview/bean/TextDragBean;-><init>(Ljava/lang/String;ZZZ)V

    .line 58
    iput p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    .line 59
    iput-boolean p3, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->isShow:Z

    return-void
.end method


# virtual methods
.method public getImage()I
    .locals 0

    .line 9
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return p0
.end method

.method public getTabModeId()I
    .locals 0

    .line 17
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->tabModeId:I

    return p0
.end method

.method public isShow()Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->isShow:Z

    return p0
.end method

.method public setImage(I)V
    .locals 0

    .line 13
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->image:I

    return-void
.end method

.method public setShow(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->isShow:Z

    return-void
.end method

.method public setTabModeId(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextDragBean;->tabModeId:I

    return-void
.end method
