.class public Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;
.super Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;
.source "ImageTextBean.java"


# instance fields
.field private img:I

.field private imgUrl:Ljava/lang/String;

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    .line 17
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->img:I

    .line 18
    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/android/camera/ui/dragrecycleview/base/item/BaseItemData;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->imgUrl:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getImg()I
    .locals 0

    .line 27
    iget p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->img:I

    return p0
.end method

.method public getImgUrl()Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->imgUrl:Ljava/lang/String;

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->text:Ljava/lang/String;

    return-object p0
.end method

.method public setImg(I)V
    .locals 0

    .line 31
    iput p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->img:I

    return-void
.end method

.method public setImgUrl(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->imgUrl:Ljava/lang/String;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->text:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/camera/ui/dragrecycleview/bean/ImageTextBean;->text:Ljava/lang/String;

    return-object p0
.end method
