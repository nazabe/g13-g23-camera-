.class public Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;
.super Ljava/lang/Object;
.source "ImageBean.java"


# instance fields
.field private img:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;->img:I

    return-void
.end method


# virtual methods
.method public getImg()I
    .locals 0

    .line 15
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;->img:I

    return p0
.end method

.method public setImg(I)V
    .locals 0

    .line 19
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;->img:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageBean;->img:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
