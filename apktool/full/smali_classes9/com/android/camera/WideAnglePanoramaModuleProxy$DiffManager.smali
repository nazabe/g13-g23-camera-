.class Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DiffManager"
.end annotation


# static fields
.field private static final NUM:I = 0x5


# instance fields
.field private add_num:I

.field private ave:D

.field private index:I

.field private final pos:[D

.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;


# direct methods
.method public constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V
    .locals 0

    .line 734
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x5

    new-array p1, p1, [D

    .line 729
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->pos:[D

    .line 735
    invoke-virtual {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->clear()V

    return-void
.end method

.method private calc()V
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 760
    :goto_0
    iget v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->add_num:I

    if-ge v2, v3, :cond_0

    .line 761
    iget-object v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->pos:[D

    aget-wide v3, v3, v2

    add-double/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    int-to-double v2, v3

    div-double/2addr v0, v2

    .line 763
    iput-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->ave:D

    return-void
.end method


# virtual methods
.method public add(D)V
    .locals 2

    .line 747
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->pos:[D

    iget v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->index:I

    aput-wide p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 748
    iput v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->index:I

    const/4 p1, 0x5

    if-lt v1, p1, :cond_0

    const/4 p2, 0x0

    .line 750
    iput p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->index:I

    .line 752
    :cond_0
    iget p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->add_num:I

    if-ge p2, p1, :cond_1

    add-int/lit8 p2, p2, 0x1

    .line 753
    iput p2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->add_num:I

    .line 755
    :cond_1
    invoke-direct {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->calc()V

    return-void
.end method

.method public clear()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    .line 740
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->pos:[D

    const-wide/16 v3, 0x0

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 742
    :cond_0
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->index:I

    .line 743
    iput v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->add_num:I

    return-void
.end method

.method public getDiff()D
    .locals 2

    .line 767
    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->ave:D

    return-wide v0
.end method
