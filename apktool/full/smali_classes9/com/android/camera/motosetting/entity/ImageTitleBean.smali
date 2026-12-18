.class public Lcom/android/camera/motosetting/entity/ImageTitleBean;
.super Ljava/lang/Object;
.source "ImageTitleBean.java"


# instance fields
.field private dataStr:Ljava/lang/String;

.field private imageResId:I

.field private sign:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataStr()Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->dataStr:Ljava/lang/String;

    return-object p0
.end method

.method public getImageResId()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->imageResId:I

    return p0
.end method

.method public getSign()Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->sign:Ljava/lang/String;

    return-object p0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->title:Ljava/lang/String;

    return-object p0
.end method

.method public setDataStr(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->dataStr:Ljava/lang/String;

    return-void
.end method

.method public setImageResId(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->imageResId:I

    return-void
.end method

.method public setSign(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->sign:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/ImageTitleBean;->title:Ljava/lang/String;

    return-void
.end method
