.class public Lcom/android/camera/BabySnapBean;
.super Ljava/lang/Object;
.source "BabySnapBean.java"


# instance fields
.field private drawID:I

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/android/camera/BabySnapBean;->name:Ljava/lang/String;

    .line 10
    iput p2, p0, Lcom/android/camera/BabySnapBean;->drawID:I

    return-void
.end method


# virtual methods
.method public getDrawID()I
    .locals 0

    .line 19
    iget p0, p0, Lcom/android/camera/BabySnapBean;->drawID:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/android/camera/BabySnapBean;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setDrawID(I)V
    .locals 0

    .line 22
    iput p1, p0, Lcom/android/camera/BabySnapBean;->drawID:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/android/camera/BabySnapBean;->name:Ljava/lang/String;

    return-void
.end method
