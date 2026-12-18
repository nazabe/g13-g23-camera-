.class public Lcom/android/camera/ui/SelectorItem;
.super Ljava/lang/Object;
.source "SelectorItem.java"


# instance fields
.field public imageView:I

.field public key:Ljava/lang/String;

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    .line 17
    iput p2, p0, Lcom/android/camera/ui/SelectorItem;->imageView:I

    .line 18
    iput-object p3, p0, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setImageResource(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/android/camera/ui/SelectorItem;->imageView:I

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/android/camera/ui/SelectorItem;->key:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/android/camera/ui/SelectorItem;->name:Ljava/lang/String;

    return-void
.end method
